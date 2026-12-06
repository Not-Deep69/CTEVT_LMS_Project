namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a course category.
    /// Maps to: dbo.Categories
    /// </summary>
    public class Category
    {
        public int CategoryID { get; set; }
        public string CategoryName { get; set; }
    }
}
