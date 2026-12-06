using System.Collections.Generic;
using CTEVT_LMS.DAL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.BLL
{
    public class UserBLL
    {
        private readonly UserDAL _userDAL = new UserDAL();

        public User GetByID(int userID) => _userDAL.GetByID(userID);
        public List<User> GetAll() => _userDAL.GetAll();
        public List<User> GetByRole(int roleID) => _userDAL.GetByRole(roleID);
        public int GetCount() => _userDAL.GetCount();
        public int GetCountByRole(int roleID) => _userDAL.GetCountByRole(roleID);

        public bool UpdateProfile(int userID, string name, string email)
        {
            User user = _userDAL.GetByID(userID);
            if (user == null) return false;

            // Check for duplicate email (exclude current user)
            if (_userDAL.EmailExists(email, userID)) return false;

            user.Name = name.Trim();
            user.Email = email.Trim().ToLower();
            return _userDAL.Update(user) > 0;
        }

        public bool UpdateStatus(int userID, bool status)
        {
            User user = _userDAL.GetByID(userID);
            if (user == null) return false;
            user.Status = status;
            return _userDAL.Update(user) > 0;
        }

        public bool UpdateRole(int userID, int roleID)
        {
            User user = _userDAL.GetByID(userID);
            if (user == null) return false;
            user.RoleID = roleID;
            return _userDAL.Update(user) > 0;
        }

        public bool Delete(int userID) => _userDAL.Delete(userID) > 0;

        public List<User> GetRecent(int count)
        {
            List<User> all = _userDAL.GetAll();
            // GetAll returns ordered by UserID asc; reverse for recent first
            all.Reverse();
            if (all.Count > count) return all.GetRange(0, count);
            return all;
        }

        public bool SetActive(int userID, bool active) => UpdateStatus(userID, active);
    }
}
