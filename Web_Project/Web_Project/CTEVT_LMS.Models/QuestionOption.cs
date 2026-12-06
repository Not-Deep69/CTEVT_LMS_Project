namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a multiple-choice option for a quiz question.
    /// Maps to: dbo.QuestionOptions
    /// </summary>
    public class QuestionOption
    {
        public int OptionID { get; set; }
        public int QuestionID { get; set; }
        public string OptionText { get; set; }
        public bool IsCorrect { get; set; }
    }
}
