using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class TutorDashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int userID = (int)Session["CurrentUserID"];
                lblName.Text = Session["CurrentUserName"]?.ToString();

                CourseBLL courseBLL = new CourseBLL();
                AssignmentBLL assignmentBLL = new AssignmentBLL();
                AnnouncementBLL announcementBLL = new AnnouncementBLL();

                var courses = courseBLL.GetByTutor(userID);
                lblCourses.Text = courses.Count.ToString();

                int totalStudents = 0;
                int pendingGrades = 0;
                foreach (var c in courses)
                {
                    totalStudents += c.EnrollmentCount;
                    var assignments = assignmentBLL.GetByCourse(c.CourseID);
                    foreach (var a in assignments)
                    {
                        var subs = assignmentBLL.GetSubmissionsByAssignment(a.AssignmentID);
                        pendingGrades += subs.Count(s => !s.Marks.HasValue);
                    }
                }
                lblStudents.Text = totalStudents.ToString();
                lblPending.Text = pendingGrades.ToString();

                var announcements = announcementBLL.GetByUser(userID);
                lblAnnouncements.Text = announcements.Count.ToString();

                if (courses.Count > 0) { rptCourses.DataSource = courses; rptCourses.DataBind(); }
                else { pnlNoCourses.Visible = true; }

                rptAnnouncements.DataSource = announcementBLL.GetRecent(5);
                rptAnnouncements.DataBind();
            }
        }
    }
}
