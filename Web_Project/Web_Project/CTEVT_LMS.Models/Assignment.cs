using System;

namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a course assignment with a deadline.
    /// Maps to: dbo.Assignments
    /// </summary>
    public class Assignment
    {
        public int AssignmentID { get; set; }
        public int CourseID { get; set; }
        public string Title { get; set; }
        public string Description { get; set; }
        public DateTime Deadline { get; set; }

        // Navigation properties
        public string CourseName { get; set; }
        public int SubmissionCount { get; set; }
        public bool IsOverdue { get { return DateTime.Now > Deadline; } }
    }
}
