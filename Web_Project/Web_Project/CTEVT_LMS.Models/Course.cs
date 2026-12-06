namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a course in the LMS.
    /// Maps to: dbo.Courses
    /// </summary>
    public class Course
    {
        public int CourseID { get; set; }
        public string Title { get; set; }
        public string Description { get; set; }
        public int TutorID { get; set; }
        public int CategoryID { get; set; }
        public string Status { get; set; }

        // Navigation / display properties (populated via JOINs)
        public string TutorName { get; set; }
        public string CategoryName { get; set; }
        public int EnrollmentCount { get; set; }
        public int LessonCount { get; set; }
    }
}
