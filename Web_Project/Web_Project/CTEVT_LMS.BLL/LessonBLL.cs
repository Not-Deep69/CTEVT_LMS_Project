using System.Collections.Generic;
using CTEVT_LMS.DAL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.BLL
{
    public class LessonBLL
    {
        private readonly LessonDAL _lessonDAL = new LessonDAL();
        private readonly ResourceDAL _resourceDAL = new ResourceDAL();

        public int Create(Lesson lesson) => _lessonDAL.Insert(lesson);
        public Lesson GetByID(int lessonID) => _lessonDAL.GetByID(lessonID);
        public List<Lesson> GetByCourse(int courseID) => _lessonDAL.GetByCourse(courseID);
        public bool Update(Lesson lesson) => _lessonDAL.Update(lesson) > 0;
        public bool Delete(int lessonID) => _lessonDAL.Delete(lessonID) > 0;

        // Resources
        public int AddResource(Resource resource) => _resourceDAL.Insert(resource);
        public List<Resource> GetResources(int lessonID) => _resourceDAL.GetByLesson(lessonID);
        public bool DeleteResource(int resourceID) => _resourceDAL.Delete(resourceID) > 0;
    }
}
