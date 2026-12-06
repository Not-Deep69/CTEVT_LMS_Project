using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    public class ResourceDAL
    {
        public int Insert(Resource resource)
        {
            string query = @"INSERT INTO Resources (LessonID, FileName, FilePath)
                             VALUES (@LessonID, @FileName, @FilePath);
                             SELECT SCOPE_IDENTITY();";
            return Convert.ToInt32(DBHelper.ExecuteScalar(query,
                new SqlParameter("@LessonID", resource.LessonID),
                new SqlParameter("@FileName", resource.FileName),
                new SqlParameter("@FilePath", resource.FilePath)));
        }

        public List<Resource> GetByLesson(int lessonID)
        {
            string query = @"SELECT ResourceID, LessonID, FileName, FilePath
                             FROM Resources WHERE LessonID = @LessonID ORDER BY ResourceID";
            DataTable dt = DBHelper.ExecuteQuery(query, new SqlParameter("@LessonID", lessonID));
            List<Resource> list = new List<Resource>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new Resource
                {
                    ResourceID = (int)row["ResourceID"],
                    LessonID = (int)row["LessonID"],
                    FileName = row["FileName"].ToString(),
                    FilePath = row["FilePath"].ToString()
                });
            }
            return list;
        }

        public int Delete(int resourceID)
        {
            return DBHelper.ExecuteNonQuery("DELETE FROM Resources WHERE ResourceID = @ID",
                new SqlParameter("@ID", resourceID));
        }
    }
}
