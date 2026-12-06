using System;
using System.Web.UI;
using CTEVT_LMS.BLL;

namespace CTEVT_LMS.Web
{
    public partial class DefaultPage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
                LoadCourses();
                LoadAnnouncements();
            }
        }

        private void LoadStats()
        {
            try
            {
                CourseBLL courseBLL = new CourseBLL();
                UserBLL userBLL = new UserBLL();

                lblCourseCount.Text = courseBLL.GetCount().ToString();
                lblStudentCount.Text = userBLL.GetCountByRole(3).ToString(); // RoleID 3 = Student
                lblTutorCount.Text = userBLL.GetCountByRole(2).ToString();   // RoleID 2 = Tutor
                lblEnrollCount.Text = courseBLL.GetEnrollmentCount().ToString();
            }
            catch
            {
                // If DB not available, show defaults
            }
        }

        private void LoadCourses()
        {
            try
            {
                CourseBLL courseBLL = new CourseBLL();
                var courses = courseBLL.GetActive();
                rptCourses.DataSource = courses;
                rptCourses.DataBind();
            }
            catch
            {
                // Silently fail — homepage should still render
            }
        }

        private void LoadAnnouncements()
        {
            try
            {
                AnnouncementBLL announcementBLL = new AnnouncementBLL();
                var announcements = announcementBLL.GetRecent(4);
                rptAnnouncements.DataSource = announcements;
                rptAnnouncements.DataBind();
            }
            catch
            {
                // Silently fail
            }
        }
    }
}
