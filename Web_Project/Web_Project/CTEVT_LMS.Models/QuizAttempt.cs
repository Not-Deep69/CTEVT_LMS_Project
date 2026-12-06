using System;

namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a student's quiz attempt and score.
    /// Maps to: dbo.QuizAttempts
    /// </summary>
    public class QuizAttempt
    {
        public int AttemptID { get; set; }
        public int UserID { get; set; }
        public int QuizID { get; set; }
        public decimal Score { get; set; }
        public DateTime AttemptDate { get; set; }

        // Navigation properties
        public string StudentName { get; set; }
        public string QuizTitle { get; set; }
    }
}
