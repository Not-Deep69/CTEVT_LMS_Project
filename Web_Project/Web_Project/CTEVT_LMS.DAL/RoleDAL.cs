using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    /// <summary>
    /// Data Access Layer for Role operations.
    /// </summary>
    public class RoleDAL
    {
        public List<Role> GetAll()
        {
            string query = "SELECT RoleID, RoleName FROM Roles ORDER BY RoleID";
            DataTable dt = DBHelper.ExecuteQuery(query);

            List<Role> roles = new List<Role>();
            foreach (DataRow row in dt.Rows)
            {
                roles.Add(new Role
                {
                    RoleID = (int)row["RoleID"],
                    RoleName = row["RoleName"].ToString()
                });
            }
            return roles;
        }

        public Role GetByID(int roleID)
        {
            string query = "SELECT RoleID, RoleName FROM Roles WHERE RoleID = @RoleID";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@RoleID", roleID));

            if (dt.Rows.Count == 0) return null;

            DataRow row = dt.Rows[0];
            return new Role
            {
                RoleID = (int)row["RoleID"],
                RoleName = row["RoleName"].ToString()
            };
        }
    }
}
