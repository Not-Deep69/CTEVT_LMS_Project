using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    /// <summary>
    /// Data Access Layer for User CRUD operations.
    /// </summary>
    public class UserDAL
    {
        public int Insert(User user)
        {
            string query = @"INSERT INTO Users (RoleID, Name, Email, PasswordHash, PasswordSalt, Status)
                             VALUES (@RoleID, @Name, @Email, @PasswordHash, @PasswordSalt, @Status);
                             SELECT SCOPE_IDENTITY();";

            object result = DBHelper.ExecuteScalar(query,
                new SqlParameter("@RoleID", user.RoleID),
                new SqlParameter("@Name", user.Name),
                new SqlParameter("@Email", user.Email),
                new SqlParameter("@PasswordHash", user.PasswordHash),
                new SqlParameter("@PasswordSalt", user.PasswordSalt),
                new SqlParameter("@Status", user.Status));

            return Convert.ToInt32(result);
        }

        public User GetByID(int userID)
        {
            string query = @"SELECT u.UserID, u.RoleID, u.Name, u.Email, 
                                    u.PasswordHash, u.PasswordSalt, u.Status,
                                    r.RoleName
                             FROM Users u
                             INNER JOIN Roles r ON u.RoleID = r.RoleID
                             WHERE u.UserID = @UserID";

            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@UserID", userID));
            if (dt.Rows.Count == 0) return null;
            return MapUser(dt.Rows[0]);
        }

        public User GetByEmail(string email)
        {
            string query = @"SELECT u.UserID, u.RoleID, u.Name, u.Email, 
                                    u.PasswordHash, u.PasswordSalt, u.Status,
                                    r.RoleName
                             FROM Users u
                             INNER JOIN Roles r ON u.RoleID = r.RoleID
                             WHERE u.Email = @Email";

            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@Email", email));
            if (dt.Rows.Count == 0) return null;
            return MapUser(dt.Rows[0]);
        }

        public List<User> GetAll()
        {
            string query = @"SELECT u.UserID, u.RoleID, u.Name, u.Email, 
                                    u.PasswordHash, u.PasswordSalt, u.Status,
                                    r.RoleName
                             FROM Users u
                             INNER JOIN Roles r ON u.RoleID = r.RoleID
                             ORDER BY u.UserID";

            DataTable dt = DBHelper.ExecuteQuery(query);
            List<User> users = new List<User>();
            foreach (DataRow row in dt.Rows)
                users.Add(MapUser(row));
            return users;
        }

        public List<User> GetByRole(int roleID)
        {
            string query = @"SELECT u.UserID, u.RoleID, u.Name, u.Email, 
                                    u.PasswordHash, u.PasswordSalt, u.Status,
                                    r.RoleName
                             FROM Users u
                             INNER JOIN Roles r ON u.RoleID = r.RoleID
                             WHERE u.RoleID = @RoleID
                             ORDER BY u.Name";

            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@RoleID", roleID));
            List<User> users = new List<User>();
            foreach (DataRow row in dt.Rows)
                users.Add(MapUser(row));
            return users;
        }

        public int Update(User user)
        {
            string query = @"UPDATE Users 
                             SET RoleID = @RoleID, Name = @Name, Email = @Email, Status = @Status
                             WHERE UserID = @UserID";

            return DBHelper.ExecuteNonQuery(query,
                new SqlParameter("@RoleID", user.RoleID),
                new SqlParameter("@Name", user.Name),
                new SqlParameter("@Email", user.Email),
                new SqlParameter("@Status", user.Status),
                new SqlParameter("@UserID", user.UserID));
        }

        public int UpdatePassword(int userID, string passwordHash, string passwordSalt)
        {
            string query = @"UPDATE Users 
                             SET PasswordHash = @PasswordHash, PasswordSalt = @PasswordSalt
                             WHERE UserID = @UserID";

            return DBHelper.ExecuteNonQuery(query,
                new SqlParameter("@PasswordHash", passwordHash),
                new SqlParameter("@PasswordSalt", passwordSalt),
                new SqlParameter("@UserID", userID));
        }

        public int Delete(int userID)
        {
            string query = "DELETE FROM Users WHERE UserID = @UserID";
            return DBHelper.ExecuteNonQuery(query, new SqlParameter("@UserID", userID));
        }

        public bool EmailExists(string email, int excludeUserID = 0)
        {
            string query = "SELECT COUNT(*) FROM Users WHERE Email = @Email AND UserID <> @ExcludeID";
            object result = DBHelper.ExecuteScalar(query,
                new SqlParameter("@Email", email),
                new SqlParameter("@ExcludeID", excludeUserID));
            return Convert.ToInt32(result) > 0;
        }

        public int GetCount()
        {
            object result = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Users");
            return Convert.ToInt32(result);
        }

        public int GetCountByRole(int roleID)
        {
            object result = DBHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM Users WHERE RoleID = @RoleID",
                new SqlParameter("@RoleID", roleID));
            return Convert.ToInt32(result);
        }

        private User MapUser(DataRow row)
        {
            return new User
            {
                UserID = (int)row["UserID"],
                RoleID = (int)row["RoleID"],
                Name = row["Name"].ToString(),
                Email = row["Email"].ToString(),
                PasswordHash = row["PasswordHash"].ToString(),
                PasswordSalt = row["PasswordSalt"].ToString(),
                Status = (bool)row["Status"],
                RoleName = row["RoleName"].ToString()
            };
        }
    }
}
