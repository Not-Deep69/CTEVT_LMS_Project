namespace CTEVT_LMS.Models
{
    /// <summary>
    /// Represents a user role in the system (Admin, Tutor, Student).
    /// Maps to: dbo.Roles
    /// </summary>
    public class Role
    {
        public int RoleID { get; set; }
        public string RoleName { get; set; }
    }
}
