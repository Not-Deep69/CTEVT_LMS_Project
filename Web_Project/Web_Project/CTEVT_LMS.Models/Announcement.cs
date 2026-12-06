using System;

namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a system or course announcement.
    /// Maps to: dbo.Announcements
    /// </summary>
    public class Announcement
    {
        public int AnnouncementID { get; set; }
        public int UserID { get; set; }
        public string Title { get; set; }
        public string Message { get; set; }
        public DateTime DateCreated { get; set; }

        // Navigation property
        public string AuthorName { get; set; }
    }
}
