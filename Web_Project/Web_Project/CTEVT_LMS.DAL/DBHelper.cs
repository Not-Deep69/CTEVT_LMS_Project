using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace CTEVT_LMS.DAL
{
    /// <summary>
    /// Centralized database connection helper.
    /// Reads the connection string from Web.config.
    /// All DAL classes use this to get connections.
    /// </summary>
    public static class DBHelper
    {
        private static readonly string _connectionString;

        static DBHelper()
        {
            _connectionString = ConfigurationManager.ConnectionStrings["CTEVT_LMS_DB"]?.ConnectionString;
            if (string.IsNullOrEmpty(_connectionString))
            {
                throw new InvalidOperationException(
                    "Connection string 'CTEVT_LMS_DB' not found in Web.config. " +
                    "Please add a valid connection string.");
            }
        }

        /// <summary>
        /// Creates and returns a new SqlConnection.
        /// Caller is responsible for opening and disposing the connection.
        /// </summary>
        public static SqlConnection GetConnection()
        {
            return new SqlConnection(_connectionString);
        }

        /// <summary>
        /// Executes a non-query command (INSERT, UPDATE, DELETE).
        /// Returns the number of rows affected.
        /// </summary>
        public static int ExecuteNonQuery(string query, params SqlParameter[] parameters)
        {
            using (SqlConnection conn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.CommandType = CommandType.Text;
                if (parameters != null)
                    cmd.Parameters.AddRange(parameters);

                conn.Open();
                return cmd.ExecuteNonQuery();
            }
        }

        /// <summary>
        /// Executes a scalar query and returns the first column of the first row.
        /// Useful for COUNT, MAX, identity retrieval, etc.
        /// </summary>
        public static object ExecuteScalar(string query, params SqlParameter[] parameters)
        {
            using (SqlConnection conn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.CommandType = CommandType.Text;
                if (parameters != null)
                    cmd.Parameters.AddRange(parameters);

                conn.Open();
                return cmd.ExecuteScalar();
            }
        }

        /// <summary>
        /// Executes a SELECT query and returns a filled DataTable.
        /// </summary>
        public static DataTable ExecuteQuery(string query, params SqlParameter[] parameters)
        {
            using (SqlConnection conn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.CommandType = CommandType.Text;
                if (parameters != null)
                    cmd.Parameters.AddRange(parameters);

                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    conn.Open();
                    adapter.Fill(dt);
                    return dt;
                }
            }
        }
    }
}
