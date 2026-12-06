using System.Collections.Generic;

namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a question in a quiz.
    /// Maps to: dbo.Questions
    /// </summary>
    public class Question
    {
        public int QuestionID { get; set; }
        public int QuizID { get; set; }
        public string QuestionText { get; set; }

        // Navigation property: options for this question
        public List<QuestionOption> Options { get; set; }

        public Question()
        {
            Options = new List<QuestionOption>();
        }
    }
}
