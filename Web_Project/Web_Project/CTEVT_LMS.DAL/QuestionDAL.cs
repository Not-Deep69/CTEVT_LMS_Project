using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    public class QuestionDAL
    {
        public int Insert(Question question)
        {
            string query = @"INSERT INTO Questions (QuizID, QuestionText)
                             VALUES (@QuizID, @QuestionText);
                             SELECT SCOPE_IDENTITY();";
            return Convert.ToInt32(DBHelper.ExecuteScalar(query,
                new SqlParameter("@QuizID", question.QuizID),
                new SqlParameter("@QuestionText", question.QuestionText)));
        }

        public List<Question> GetByQuiz(int quizID)
        {
            string query = "SELECT QuestionID, QuizID, QuestionText FROM Questions WHERE QuizID = @QuizID ORDER BY QuestionID";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@QuizID", quizID));
            List<Question> list = new List<Question>();
            foreach (DataRow row in dt.Rows)
                list.Add(new Question { QuestionID = (int)row["QuestionID"], QuizID = (int)row["QuizID"], QuestionText = row["QuestionText"].ToString() });
            return list;
        }

        public List<Question> GetByQuizWithOptions(int quizID)
        {
            List<Question> questions = GetByQuiz(quizID);
            QuestionOptionDAL optionDAL = new QuestionOptionDAL();
            foreach (Question q in questions)
                q.Options = optionDAL.GetByQuestion(q.QuestionID);
            return questions;
        }

        public int DeleteByQuiz(int quizID)
        {
            return DBHelper.ExecuteNonQuery("DELETE FROM Questions WHERE QuizID = @ID", new SqlParameter("@ID", quizID));
        }
    }
}
