using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    public class QuizAttemptDAL
    {
        public int Insert(QuizAttempt attempt)
        {
            string query = @"INSERT INTO QuizAttempts (UserID, QuizID, Score, AttemptDate)
                             VALUES (@UserID, @QuizID, @Score, GETDATE());
                             SELECT SCOPE_IDENTITY();";
            return Convert.ToInt32(DBHelper.ExecuteScalar(query,
                new SqlParameter("@QuizID", attempt.QuizID),
                new SqlParameter("@UserID", attempt.UserID),
                new SqlParameter("@Score", attempt.Score)));
        }

        public bool HasAttempted(int userID, int quizID)
        {
            object result = DBHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM QuizAttempts WHERE UserID = @UID AND QuizID = @QID",
                new SqlParameter("@UID", userID), new SqlParameter("@QID", quizID));
            return Convert.ToInt32(result) > 0;
        }

        public QuizAttempt GetByUserAndQuiz(int userID, int quizID)
        {
            string query = @"SELECT qa.AttemptID, qa.QuizID, qa.UserID, qa.Score, qa.AttemptDate,
                                    u.Name AS StudentName, q.Title AS QuizTitle
                             FROM QuizAttempts qa
                             INNER JOIN Users u ON qa.UserID = u.UserID
                             INNER JOIN Quizzes q ON qa.QuizID = q.QuizID
                             WHERE qa.UserID = @UID AND qa.QuizID = @QID";
            DataTable dt = DBHelper.ExecuteQuery(query,
                new SqlParameter("@UID", userID), new SqlParameter("@QID", quizID));
            if (dt.Rows.Count == 0) return null;
            return MapAttempt(dt.Rows[0]);
        }

        public List<QuizAttempt> GetByUser(int userID)
        {
            string query = @"SELECT qa.AttemptID, qa.QuizID, qa.UserID, qa.Score, qa.AttemptDate,
                                    u.Name AS StudentName, q.Title AS QuizTitle
                             FROM QuizAttempts qa
                             INNER JOIN Users u ON qa.UserID = u.UserID
                             INNER JOIN Quizzes q ON qa.QuizID = q.QuizID
                             WHERE qa.UserID = @UID ORDER BY qa.AttemptDate DESC";
            return MapAttempts(DBHelper.ExecuteQuery(query, new SqlParameter("@UID", userID)));
        }

        public List<QuizAttempt> GetByQuiz(int quizID)
        {
            string query = @"SELECT qa.AttemptID, qa.QuizID, qa.UserID, qa.Score, qa.AttemptDate,
                                    u.Name AS StudentName, q.Title AS QuizTitle
                             FROM QuizAttempts qa
                             INNER JOIN Users u ON qa.UserID = u.UserID
                             INNER JOIN Quizzes q ON qa.QuizID = q.QuizID
                             WHERE qa.QuizID = @QID ORDER BY qa.AttemptDate DESC";
            return MapAttempts(DBHelper.ExecuteQuery(query, new SqlParameter("@QID", quizID)));
        }

        private List<QuizAttempt> MapAttempts(DataTable dt)
        {
            List<QuizAttempt> list = new List<QuizAttempt>();
            foreach (DataRow row in dt.Rows) list.Add(MapAttempt(row));
            return list;
        }

        private QuizAttempt MapAttempt(DataRow row)
        {
            return new QuizAttempt
            {
                AttemptID = (int)row["AttemptID"],
                QuizID = (int)row["QuizID"],
                UserID = (int)row["UserID"],
                Score = Convert.ToDecimal(row["Score"]),
                AttemptDate = (DateTime)row["AttemptDate"],
                StudentName = row["StudentName"].ToString(),
                QuizTitle = row["QuizTitle"].ToString()
            };
        }
    }
}
