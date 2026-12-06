namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a lesson within a course.
    /// Maps to: dbo.Lessons
    /// </summary>
    public class Lesson
    {
        public int LessonID { get; set; }
        public int CourseID { get; set; }
        public string Title { get; set; }
        public string Content { get; set; }
        public string VideoURL { get; set; }

        // Navigation property
        public string CourseName { get; set; }
    }
}
