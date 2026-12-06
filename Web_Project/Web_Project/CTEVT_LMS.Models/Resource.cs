namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a downloadable resource attached to a lesson.
    /// Maps to: dbo.Resources
    /// </summary>
    public class Resource
    {
        public int ResourceID { get; set; }
        public int LessonID { get; set; }
        public string FileName { get; set; }
        public string FilePath { get; set; }
    }
}
