namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a quiz within a course.
    /// Maps to: dbo.Quizzes
    /// </summary>
    public class Quiz
    {
        public int QuizID { get; set; }
        public int CourseID { get; set; }
        public string Title { get; set; }

        // Navigation properties
        public string CourseName { get; set; }
        public int QuestionCount { get; set; }
    }
}
