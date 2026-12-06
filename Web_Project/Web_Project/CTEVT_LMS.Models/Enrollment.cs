using System;

namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a student's enrollment in a course.
    /// Maps to: dbo.Enrollments
    /// </summary>
    public class Enrollment
    {
        public int EnrollmentID { get; set; }
        public int UserID { get; set; }
        public int CourseID { get; set; }
        public DateTime EnrolledDate { get; set; }

        // Navigation properties
        public string StudentName { get; set; }
        public string CourseName { get; set; }
    }
}
