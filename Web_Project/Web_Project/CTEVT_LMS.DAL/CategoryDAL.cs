using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    public class CategoryDAL
    {
        public List<Category> GetAll()
        {
            string query = "SELECT CategoryId, CategoryName FROM Categories ORDER BY CategoryName";
            DataTable dt = DBHelper.ExecuteQuery(query);
            List<Category> list = new List<Category>();
            foreach (DataRow row in dt.Rows)
                list.Add(new Category { CategoryID = (int)row["CategoryId"], CategoryName = row["CategoryName"].ToString() });
            return list;
        }

        public Category GetByID(int id)
        {
            DataTable dt = DBHelper.ExecuteQuery("SELECT CategoryId, CategoryName FROM Categories WHERE CategoryId = @ID",
                new SqlParameter("@ID", id));
            if (dt.Rows.Count == 0) return null;
            return new Category { CategoryID = (int)dt.Rows[0]["CategoryId"], CategoryName = dt.Rows[0]["CategoryName"].ToString() };
        }

        public int Insert(Category cat)
        {
            return Convert.ToInt32(DBHelper.ExecuteScalar(
                "INSERT INTO Categories (CategoryName) VALUES (@Name); SELECT SCOPE_IDENTITY();",
                new SqlParameter("@Name", cat.CategoryName)));
        }

        public int Update(Category cat)
        {
            return DBHelper.ExecuteNonQuery("UPDATE Categories SET CategoryName = @Name WHERE CategoryId = @ID",
                new SqlParameter("@Name", cat.CategoryName), new SqlParameter("@ID", cat.CategoryID));
        }

        public int Delete(int id)
        {
            return DBHelper.ExecuteNonQuery("DELETE FROM Categories WHERE CategoryId = @ID", new SqlParameter("@ID", id));
        }
    }
}
