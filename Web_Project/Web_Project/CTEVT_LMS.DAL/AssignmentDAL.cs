using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    public class AssignmentDAL
    {
        public int Insert(Assignment assignment)
        {
            string query = @"INSERT INTO Assignments (CourseID, Title, Description, Deadline)
                             VALUES (@CourseID, @Title, @Description, @Deadline);
                             SELECT SCOPE_IDENTITY();";
            return Convert.ToInt32(DBHelper.ExecuteScalar(query,
                new SqlParameter("@CourseID", assignment.CourseID),
                new SqlParameter("@Title", assignment.Title),
                new SqlParameter("@Description", (object)assignment.Description ?? DBNull.Value),
                new SqlParameter("@Deadline", assignment.Deadline)));
        }

        public Assignment GetByID(int id)
        {
            string query = @"SELECT AssignmentID, CourseID, Title, Description, Deadline
                             FROM Assignments WHERE AssignmentID = @ID";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@ID", id));
            if (dt.Rows.Count == 0) return null;
            return MapAssignment(dt.Rows[0]);
        }

        public List<Assignment> GetByCourse(int courseID)
        {
            string query = @"SELECT AssignmentID, CourseID, Title, Description, Deadline
                             FROM Assignments WHERE CourseID = @CourseID ORDER BY Deadline DESC";
            return MapAssignments(DBHelper.ExecuteQuery(query, new SqlParameter("@CourseID", courseID)));
        }

        public List<Assignment> GetByStudentCourses(int studentID)
        {
            string query = @"SELECT a.AssignmentID, a.CourseID, a.Title, a.Description, a.Deadline
                             FROM Assignments a
                             INNER JOIN Enrollments e ON a.CourseID = e.CourseID
                             WHERE e.UserID = @StudentID
                             ORDER BY a.Deadline DESC";
            return MapAssignments(DBHelper.ExecuteQuery(query, new SqlParameter("@StudentID", studentID)));
        }

        public int Update(Assignment a)
        {
            return DBHelper.ExecuteNonQuery(
                "UPDATE Assignments SET Title=@T, Description=@D, Deadline=@DL WHERE AssignmentID=@ID",
                new SqlParameter("@T", a.Title),
                new SqlParameter("@D", (object)a.Description ?? DBNull.Value),
                new SqlParameter("@DL", a.Deadline),
                new SqlParameter("@ID", a.AssignmentID));
        }

        public int Delete(int id)
        {
            return DBHelper.ExecuteNonQuery("DELETE FROM Assignments WHERE AssignmentID=@ID", new SqlParameter("@ID", id));
        }

        private List<Assignment> MapAssignments(DataTable dt)
        {
            List<Assignment> list = new List<Assignment>();
            foreach (DataRow row in dt.Rows) list.Add(MapAssignment(row));
            return list;
        }

        private Assignment MapAssignment(DataRow row)
        {
            return new Assignment
            {
                AssignmentID = (int)row["AssignmentID"],
                CourseID = (int)row["CourseID"],
                Title = row["Title"].ToString(),
                Description = row["Description"] == DBNull.Value ? null : row["Description"].ToString(),
                Deadline = (DateTime)row["Deadline"]
            };
        }
    }
}
