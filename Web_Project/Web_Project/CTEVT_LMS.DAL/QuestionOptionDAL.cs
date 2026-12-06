using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    public class QuestionOptionDAL
    {
        public int Insert(QuestionOption option)
        {
            string query = @"INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
                             VALUES (@QuestionID, @OptionText, @IsCorrect);
                             SELECT SCOPE_IDENTITY();";
            return Convert.ToInt32(DBHelper.ExecuteScalar(query,
                new SqlParameter("@QuestionID", option.QuestionID),
                new SqlParameter("@OptionText", option.OptionText),
                new SqlParameter("@IsCorrect", option.IsCorrect)));
        }

        public List<QuestionOption> GetByQuestion(int questionID)
        {
            string query = "SELECT OptionId, QuestionId, OptionText, IsCorrect FROM QuestionOptions WHERE QuestionId = @QID ORDER BY OptionId";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@QID", questionID));
            List<QuestionOption> list = new List<QuestionOption>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new QuestionOption
                {
                    OptionID = (int)row["OptionId"],
                    QuestionID = (int)row["QuestionId"],
                    OptionText = row["OptionText"].ToString(),
                    IsCorrect = (bool)row["IsCorrect"]
                });
            }
            return list;
        }

        public int DeleteByQuestion(int questionID)
        {
            return DBHelper.ExecuteNonQuery("DELETE FROM QuestionOptions WHERE QuestionId = @ID", new SqlParameter("@ID", questionID));
        }
    }
}
