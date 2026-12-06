using System.Collections.Generic;
using CTEVT_LMS.DAL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.BLL
{
    public class CourseBLL
    {
        private readonly CourseDAL _courseDAL = new CourseDAL();
        private readonly EnrollmentDAL _enrollmentDAL = new EnrollmentDAL();
        private readonly CategoryDAL _categoryDAL = new CategoryDAL();

        // Course CRUD
        public int CreateCourse(Course course) => _courseDAL.Insert(course);
        public Course GetByID(int courseID) => _courseDAL.GetByID(courseID);
        public List<Course> GetAll() => _courseDAL.GetAll();
        public List<Course> GetActive() => _courseDAL.GetActive();
        public List<Course> GetByTutor(int tutorID) => _courseDAL.GetByTutor(tutorID);
        public List<Course> GetByCategory(int categoryID) => _courseDAL.GetByCategory(categoryID);
        public List<Course> Search(string keyword) => _courseDAL.Search(keyword);
        public bool Update(Course course) => _courseDAL.Update(course) > 0;
        public bool Delete(int courseID) => _courseDAL.Delete(courseID) > 0;
        public int GetCount() => _courseDAL.GetCount();

        // Enrollment
        public bool Enroll(int userID, int courseID)
        {
            if (_enrollmentDAL.IsEnrolled(userID, courseID)) return false;
            _enrollmentDAL.Insert(new Enrollment { UserID = userID, CourseID = courseID });
            return true;
        }

        public bool IsEnrolled(int userID, int courseID) => _enrollmentDAL.IsEnrolled(userID, courseID);
        public List<Enrollment> GetEnrollmentsByUser(int userID) => _enrollmentDAL.GetByUser(userID);
        public List<Enrollment> GetEnrollmentsByCourse(int courseID) => _enrollmentDAL.GetByCourse(courseID);
        public bool Unenroll(int enrollmentID) => _enrollmentDAL.Delete(enrollmentID) > 0;
        public int GetEnrollmentCount() => _enrollmentDAL.GetCount();

        // Categories
        public List<Category> GetAllCategories() => _categoryDAL.GetAll();
        public int CreateCategory(string name) => _categoryDAL.Insert(new Category { CategoryName = name });
        public bool DeleteCategory(int categoryID) => _categoryDAL.Delete(categoryID) > 0;

        // Status management
        public bool SetStatus(int courseID, bool active)
        {
            Course course = _courseDAL.GetByID(courseID);
            if (course == null) return false;
            course.Status = active ? "Active" : "Inactive";
            return _courseDAL.Update(course) > 0;
        }
    }
}
