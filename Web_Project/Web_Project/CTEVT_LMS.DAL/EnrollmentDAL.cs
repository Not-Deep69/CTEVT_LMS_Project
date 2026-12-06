using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    public class EnrollmentDAL
    {
        public int Insert(Enrollment enrollment)
        {
            string query = @"INSERT INTO Enrollments (UserID, CourseID) VALUES (@UserID, @CourseID);
                             SELECT SCOPE_IDENTITY();";
            return Convert.ToInt32(DBHelper.ExecuteScalar(query,
                new SqlParameter("@UserID", enrollment.UserID),
                new SqlParameter("@CourseID", enrollment.CourseID)));
        }

        public List<Enrollment> GetByUser(int userID)
        {
            string query = @"SELECT e.EnrollmentID, e.UserID, e.CourseID, e.EnrolledDate,
                                    u.Name AS StudentName, c.Title AS CourseName
                             FROM Enrollments e
                             INNER JOIN Users u ON e.UserID = u.UserID
                             INNER JOIN Courses c ON e.CourseID = c.CourseID
                             WHERE e.UserID = @UserID
                             ORDER BY e.EnrolledDate DESC";
            return MapEnrollments(DBHelper.ExecuteQuery(query, new SqlParameter("@UserID", userID)));
        }

        public List<Enrollment> GetByCourse(int courseID)
        {
            string query = @"SELECT e.EnrollmentID, e.UserID, e.CourseID, e.EnrolledDate,
                                    u.Name AS StudentName, c.Title AS CourseName
                             FROM Enrollments e
                             INNER JOIN Users u ON e.UserID = u.UserID
                             INNER JOIN Courses c ON e.CourseID = c.CourseID
                             WHERE e.CourseID = @CourseID
                             ORDER BY u.Name";
            return MapEnrollments(DBHelper.ExecuteQuery(query, new SqlParameter("@CourseID", courseID)));
        }

        public bool IsEnrolled(int userID, int courseID)
        {
            object result = DBHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM Enrollments WHERE UserID = @UserID AND CourseID = @CourseID",
                new SqlParameter("@UserID", userID),
                new SqlParameter("@CourseID", courseID));
            return Convert.ToInt32(result) > 0;
        }

        public int Delete(int enrollmentID)
        {
            return DBHelper.ExecuteNonQuery("DELETE FROM Enrollments WHERE EnrollmentID = @ID",
                new SqlParameter("@ID", enrollmentID));
        }

        public int GetCount()
        {
            return Convert.ToInt32(DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Enrollments"));
        }

        private List<Enrollment> MapEnrollments(DataTable dt)
        {
            List<Enrollment> list = new List<Enrollment>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new Enrollment
                {
                    EnrollmentID = (int)row["EnrollmentID"],
                    UserID = (int)row["UserID"],
                    CourseID = (int)row["CourseID"],
                    EnrolledDate = (DateTime)row["EnrolledDate"],
                    StudentName = row["StudentName"].ToString(),
                    CourseName = row["CourseName"].ToString()
                });
            }
            return list;
        }
    }
}
