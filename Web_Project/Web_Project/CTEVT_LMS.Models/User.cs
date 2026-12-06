namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a system user (student, tutor, or admin).
    /// Maps to: dbo.Users
    /// </summary>
    public class User
    {
        public int UserID { get; set; }
        public int RoleID { get; set; }
        public string Name { get; set; }
        public string Email { get; set; }
        public string PasswordHash { get; set; }
        public string PasswordSalt { get; set; }
        public bool Status { get; set; }

        // Navigation / display properties (not stored in DB directly)
        public string RoleName { get; set; }
    }
}
