using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    public class LessonDAL
    {
        public int Insert(Lesson lesson)
        {
            string query = @"INSERT INTO Lessons (CourseID, Title, Content, VideoURL)
                             VALUES (@CourseID, @Title, @Content, @VideoURL);
                             SELECT SCOPE_IDENTITY();";
            return Convert.ToInt32(DBHelper.ExecuteScalar(query,
                new SqlParameter("@CourseID", lesson.CourseID),
                new SqlParameter("@Title", lesson.Title),
                new SqlParameter("@Content", (object)lesson.Content ?? DBNull.Value),
                new SqlParameter("@VideoURL", (object)lesson.VideoURL ?? DBNull.Value)));
        }

        public Lesson GetByID(int lessonID)
        {
            string query = @"SELECT LessonID, CourseID, Title, Content, VideoURL
                             FROM Lessons WHERE LessonID = @ID";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@ID", lessonID));
            if (dt.Rows.Count == 0) return null;
            return MapLesson(dt.Rows[0]);
        }

        public List<Lesson> GetByCourse(int courseID)
        {
            string query = @"SELECT LessonID, CourseID, Title, Content, VideoURL
                             FROM Lessons WHERE CourseID = @CourseID ORDER BY LessonID";
            return MapLessons(DBHelper.ExecuteQuery(query, new SqlParameter("@CourseID", courseID)));
        }

        public int Update(Lesson lesson)
        {
            string query = @"UPDATE Lessons SET Title = @Title, Content = @Content, VideoURL = @VideoURL
                             WHERE LessonID = @ID";
            return DBHelper.ExecuteNonQuery(query,
                new SqlParameter("@Title", lesson.Title),
                new SqlParameter("@Content", (object)lesson.Content ?? DBNull.Value),
                new SqlParameter("@VideoURL", (object)lesson.VideoURL ?? DBNull.Value),
                new SqlParameter("@ID", lesson.LessonID));
        }

        public int Delete(int lessonID)
        {
            return DBHelper.ExecuteNonQuery("DELETE FROM Lessons WHERE LessonID = @ID",
                new SqlParameter("@ID", lessonID));
        }

        private List<Lesson> MapLessons(DataTable dt)
        {
            List<Lesson> list = new List<Lesson>();
            foreach (DataRow row in dt.Rows) list.Add(MapLesson(row));
            return list;
        }

        private Lesson MapLesson(DataRow row)
        {
            return new Lesson
            {
                LessonID = (int)row["LessonID"],
                CourseID = (int)row["CourseID"],
                Title = row["Title"].ToString(),
                Content = row["Content"] == DBNull.Value ? null : row["Content"].ToString(),
                VideoURL = row["VideoURL"] == DBNull.Value ? null : row["VideoURL"].ToString()
            };
        }
    }
}
