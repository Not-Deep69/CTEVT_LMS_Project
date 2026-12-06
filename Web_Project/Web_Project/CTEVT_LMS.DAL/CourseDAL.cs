using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    public class CourseDAL
    {
        public int Insert(Course course)
        {
            string query = @"INSERT INTO Courses (Title, Description, TutorID, CategoryID, Status)
                             VALUES (@Title, @Description, @TutorID, @CategoryID, @Status);
                             SELECT SCOPE_IDENTITY();";
            return Convert.ToInt32(DBHelper.ExecuteScalar(query,
                new SqlParameter("@Title", course.Title),
                new SqlParameter("@Description", (object)course.Description ?? DBNull.Value),
                new SqlParameter("@TutorID", course.TutorID),
                new SqlParameter("@CategoryID", course.CategoryID),
                new SqlParameter("@Status", course.Status ?? "Active")));
        }

        public Course GetByID(int courseID)
        {
            string query = @"SELECT c.CourseID, c.Title, c.Description, c.TutorID, c.CategoryID, c.Status,
                                    u.Name AS TutorName, cat.CategoryName,
                                    (SELECT COUNT(*) FROM Enrollments e WHERE e.CourseID = c.CourseID) AS EnrollmentCount,
                                    (SELECT COUNT(*) FROM Lessons l WHERE l.CourseID = c.CourseID) AS LessonCount
                             FROM Courses c
                             INNER JOIN Users u ON c.TutorID = u.UserID
                             INNER JOIN Categories cat ON c.CategoryID = cat.CategoryID
                             WHERE c.CourseID = @CourseID";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@CourseID", courseID));
            if (dt.Rows.Count == 0) return null;
            return MapCourse(dt.Rows[0]);
        }

        public List<Course> GetAll()
        {
            string query = @"SELECT c.CourseID, c.Title, c.Description, c.TutorID, c.CategoryID, c.Status,
                                    u.Name AS TutorName, cat.CategoryName,
                                    (SELECT COUNT(*) FROM Enrollments e WHERE e.CourseID = c.CourseID) AS EnrollmentCount,
                                    (SELECT COUNT(*) FROM Lessons l WHERE l.CourseID = c.CourseID) AS LessonCount
                             FROM Courses c
                             INNER JOIN Users u ON c.TutorID = u.UserID
                             INNER JOIN Categories cat ON c.CategoryID = cat.CategoryID
                             ORDER BY c.CourseID DESC";
            return MapCourses(DBHelper.ExecuteQuery(query));
        }

        public List<Course> GetActive()
        {
            string query = @"SELECT c.CourseID, c.Title, c.Description, c.TutorID, c.CategoryID, c.Status,
                                    u.Name AS TutorName, cat.CategoryName,
                                    (SELECT COUNT(*) FROM Enrollments e WHERE e.CourseID = c.CourseID) AS EnrollmentCount,
                                    (SELECT COUNT(*) FROM Lessons l WHERE l.CourseID = c.CourseID) AS LessonCount
                             FROM Courses c
                             INNER JOIN Users u ON c.TutorID = u.UserID
                             INNER JOIN Categories cat ON c.CategoryID = cat.CategoryID
                             WHERE c.Status = N'Active'
                             ORDER BY c.Title";
            return MapCourses(DBHelper.ExecuteQuery(query));
        }

        public List<Course> GetByTutor(int tutorID)
        {
            string query = @"SELECT c.CourseID, c.Title, c.Description, c.TutorID, c.CategoryID, c.Status,
                                    u.Name AS TutorName, cat.CategoryName,
                                    (SELECT COUNT(*) FROM Enrollments e WHERE e.CourseID = c.CourseID) AS EnrollmentCount,
                                    (SELECT COUNT(*) FROM Lessons l WHERE l.CourseID = c.CourseID) AS LessonCount
                             FROM Courses c
                             INNER JOIN Users u ON c.TutorID = u.UserID
                             INNER JOIN Categories cat ON c.CategoryID = cat.CategoryID
                             WHERE c.TutorID = @TutorID
                             ORDER BY c.CourseID DESC";
            return MapCourses(DBHelper.ExecuteQuery(query, new SqlParameter("@TutorID", tutorID)));
        }

        public List<Course> GetByCategory(int categoryID)
        {
            string query = @"SELECT c.CourseID, c.Title, c.Description, c.TutorID, c.CategoryID, c.Status,
                                    u.Name AS TutorName, cat.CategoryName,
                                    (SELECT COUNT(*) FROM Enrollments e WHERE e.CourseID = c.CourseID) AS EnrollmentCount,
                                    (SELECT COUNT(*) FROM Lessons l WHERE l.CourseID = c.CourseID) AS LessonCount
                             FROM Courses c
                             INNER JOIN Users u ON c.TutorID = u.UserID
                             INNER JOIN Categories cat ON c.CategoryID = cat.CategoryID
                             WHERE c.CategoryID = @CategoryID AND c.Status = N'Active'
                             ORDER BY c.Title";
            return MapCourses(DBHelper.ExecuteQuery(query, new SqlParameter("@CategoryID", categoryID)));
        }

        public List<Course> Search(string keyword)
        {
            string query = @"SELECT c.CourseID, c.Title, c.Description, c.TutorID, c.CategoryID, c.Status,
                                    u.Name AS TutorName, cat.CategoryName,
                                    (SELECT COUNT(*) FROM Enrollments e WHERE e.CourseID = c.CourseID) AS EnrollmentCount,
                                    (SELECT COUNT(*) FROM Lessons l WHERE l.CourseID = c.CourseID) AS LessonCount
                             FROM Courses c
                             INNER JOIN Users u ON c.TutorID = u.UserID
                             INNER JOIN Categories cat ON c.CategoryID = cat.CategoryID
                             WHERE c.Status = N'Active' AND (c.Title LIKE @Keyword OR c.Description LIKE @Keyword)
                             ORDER BY c.Title";
            string param = "%" + keyword + "%";
            return MapCourses(DBHelper.ExecuteQuery(query, new SqlParameter("@Keyword", param)));
        }

        public int Update(Course course)
        {
            string query = @"UPDATE Courses SET Title = @Title, Description = @Description, 
                             CategoryID = @CategoryID, Status = @Status
                             WHERE CourseID = @CourseID";
            return DBHelper.ExecuteNonQuery(query,
                new SqlParameter("@Title", course.Title),
                new SqlParameter("@Description", (object)course.Description ?? DBNull.Value),
                new SqlParameter("@CategoryID", course.CategoryID),
                new SqlParameter("@Status", course.Status ?? "Active"),
                new SqlParameter("@CourseID", course.CourseID));
        }

        public int Delete(int courseID)
        {
            return DBHelper.ExecuteNonQuery("DELETE FROM Courses WHERE CourseID = @ID",
                new SqlParameter("@ID", courseID));
        }

        public int GetCount()
        {
            return Convert.ToInt32(DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Courses"));
        }

        private List<Course> MapCourses(DataTable dt)
        {
            List<Course> list = new List<Course>();
            foreach (DataRow row in dt.Rows)
                list.Add(MapCourse(row));
            return list;
        }

        private Course MapCourse(DataRow row)
        {
            return new Course
            {
                CourseID = (int)row["CourseID"],
                Title = row["Title"].ToString(),
                Description = row["Description"] == DBNull.Value ? null : row["Description"].ToString(),
                TutorID = (int)row["TutorID"],
                CategoryID = (int)row["CategoryID"],
                Status = row["Status"].ToString(),
                TutorName = row["TutorName"].ToString(),
                CategoryName = row["CategoryName"].ToString(),
                EnrollmentCount = (int)row["EnrollmentCount"],
                LessonCount = (int)row["LessonCount"]
            };
        }
    }
}
