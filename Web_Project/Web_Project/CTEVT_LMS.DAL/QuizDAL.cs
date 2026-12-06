using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    public class QuizDAL
    {
        public int Insert(Quiz quiz)
        {
            string query = @"INSERT INTO Quizzes (CourseID, Title)
                             VALUES (@CourseID, @Title);
                             SELECT SCOPE_IDENTITY();";
            return Convert.ToInt32(DBHelper.ExecuteScalar(query,
                new SqlParameter("@CourseID", quiz.CourseID),
                new SqlParameter("@Title", quiz.Title)));
        }

        public Quiz GetByID(int quizID)
        {
            string query = "SELECT QuizID, CourseID, Title FROM Quizzes WHERE QuizID = @ID";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@ID", quizID));
            if (dt.Rows.Count == 0) return null;
            return MapQuiz(dt.Rows[0]);
        }

        public List<Quiz> GetByCourse(int courseID)
        {
            string query = @"SELECT q.QuizID, q.CourseID, q.Title,
                                    (SELECT COUNT(*) FROM Questions qu WHERE qu.QuizID = q.QuizID) AS QuestionCount
                             FROM Quizzes q WHERE q.CourseID = @CourseID ORDER BY q.QuizID";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@CourseID", courseID));
            List<Quiz> list = new List<Quiz>();
            foreach (DataRow row in dt.Rows)
            {
                Quiz q = MapQuiz(row);
                q.QuestionCount = (int)row["QuestionCount"];
                list.Add(q);
            }
            return list;
        }

        public List<Quiz> GetByStudentCourses(int studentID)
        {
            string query = @"SELECT q.QuizID, q.CourseID, q.Title,
                                    (SELECT COUNT(*) FROM Questions qu WHERE qu.QuizID = q.QuizID) AS QuestionCount
                             FROM Quizzes q
                             INNER JOIN Enrollments e ON q.CourseID = e.CourseID
                             WHERE e.UserID = @StudentID ORDER BY q.QuizID";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@StudentID", studentID));
            List<Quiz> list = new List<Quiz>();
            foreach (DataRow row in dt.Rows)
            {
                Quiz q = MapQuiz(row);
                q.QuestionCount = (int)row["QuestionCount"];
                list.Add(q);
            }
            return list;
        }

        public int Delete(int quizID)
        {
            return DBHelper.ExecuteNonQuery("DELETE FROM Quizzes WHERE QuizID = @ID", new SqlParameter("@ID", quizID));
        }

        private Quiz MapQuiz(DataRow row)
        {
            return new Quiz
            {
                QuizID = (int)row["QuizID"],
                CourseID = (int)row["CourseID"],
                Title = row["Title"].ToString()
            };
        }
    }
}
