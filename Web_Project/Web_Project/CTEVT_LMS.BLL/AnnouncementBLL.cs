using System.Collections.Generic;
using CTEVT_LMS.DAL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.BLL
{
    public class AnnouncementBLL
    {
        private readonly AnnouncementDAL _dal = new AnnouncementDAL();

        public int Create(Announcement announcement) => _dal.Insert(announcement);
        public List<Announcement> GetAll() => _dal.GetAll();
        public List<Announcement> GetRecent(int count = 5) => _dal.GetRecent(count);
        public List<Announcement> GetByUser(int userID) => _dal.GetByUser(userID);
        public bool Update(Announcement announcement) => _dal.Update(announcement) > 0;
        public bool Delete(int announcementID) => _dal.Delete(announcementID) > 0;
    }
}
