using System;

namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a student's assignment submission.
    /// Maps to: dbo.Submissions
    /// </summary>
    public class Submission
    {
        public int SubmissionID { get; set; }
        public int AssignmentID { get; set; }
        public int StudentID { get; set; }
        public string FilePath { get; set; }
        public decimal? Marks { get; set; }
        public string Feedback { get; set; }
        public DateTime SubmittedDate { get; set; }

        // Navigation properties
        public string StudentName { get; set; }
        public string AssignmentTitle { get; set; }
        public bool IsGraded { get { return Marks.HasValue; } }
    }
}
