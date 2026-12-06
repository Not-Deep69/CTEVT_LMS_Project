using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    public class AnnouncementDAL
    {
        public int Insert(Announcement announcement)
        {
            string query = @"INSERT INTO Announcements (UserID, Title, Message)
                             VALUES (@UserID, @Title, @Message);
                             SELECT SCOPE_IDENTITY();";
            return Convert.ToInt32(DBHelper.ExecuteScalar(query,
                new SqlParameter("@Title", announcement.Title),
                new SqlParameter("@Message", announcement.Message),
                new SqlParameter("@UserID", announcement.UserID)));
        }

        public List<Announcement> GetAll()
        {
            string query = @"SELECT a.AnnouncementID, a.Title, a.Message, a.UserID, a.DateCreated,
                                    u.Name AS AuthorName
                             FROM Announcements a
                             INNER JOIN Users u ON a.UserID = u.UserID
                             ORDER BY a.DateCreated DESC";
            return MapAnnouncements(DBHelper.ExecuteQuery(query));
        }

        public List<Announcement> GetRecent(int count)
        {
            string query = @"SELECT TOP (@Count) a.AnnouncementID, a.Title, a.Message, a.UserID, a.DateCreated,
                                    u.Name AS AuthorName
                             FROM Announcements a
                             INNER JOIN Users u ON a.UserID = u.UserID
                             ORDER BY a.DateCreated DESC";
            return MapAnnouncements(DBHelper.ExecuteQuery(query, new SqlParameter("@Count", count)));
        }

        public List<Announcement> GetByUser(int userID)
        {
            string query = @"SELECT a.AnnouncementID, a.Title, a.Message, a.UserID, a.DateCreated,
                                    u.Name AS AuthorName
                             FROM Announcements a
                             INNER JOIN Users u ON a.UserID = u.UserID
                             WHERE a.UserID = @UserID
                             ORDER BY a.DateCreated DESC";
            return MapAnnouncements(DBHelper.ExecuteQuery(query, new SqlParameter("@UserID", userID)));
        }

        public int Update(Announcement announcement)
        {
            return DBHelper.ExecuteNonQuery("UPDATE Announcements SET Title=@T, Message=@M WHERE AnnouncementID=@ID",
                new SqlParameter("@T", announcement.Title),
                new SqlParameter("@M", announcement.Message),
                new SqlParameter("@ID", announcement.AnnouncementID));
        }

        public int Delete(int announcementID)
        {
            return DBHelper.ExecuteNonQuery("DELETE FROM Announcements WHERE AnnouncementID = @ID",
                new SqlParameter("@ID", announcementID));
        }

        private List<Announcement> MapAnnouncements(DataTable dt)
        {
            List<Announcement> list = new List<Announcement>();
            foreach (DataRow row in dt.Rows)
            {
                list.Add(new Announcement
                {
                    AnnouncementID = (int)row["AnnouncementID"],
                    Title = row["Title"].ToString(),
                    Message = row["Message"].ToString(),
                    UserID = (int)row["UserID"],
                    DateCreated = (DateTime)row["DateCreated"],
                    AuthorName = row["AuthorName"].ToString()
                });
            }
            return list;
        }
    }
}
