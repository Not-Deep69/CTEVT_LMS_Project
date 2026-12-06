using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class StudentDashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int userID = (int)Session["CurrentUserID"];
                lblName.Text = Session["CurrentUserName"]?.ToString();
                LoadStats(userID);
                LoadCourses(userID);
                LoadAnnouncements();
            }
        }

        private void LoadStats(int userID)
        {
            try
            {
                CourseBLL courseBLL = new CourseBLL();
                QuizBLL quizBLL = new QuizBLL();
                AssignmentBLL assignmentBLL = new AssignmentBLL();

                var enrollments = courseBLL.GetEnrollmentsByUser(userID);
                lblCourses.Text = enrollments.Count.ToString();

                var attempts = quizBLL.GetAttemptsByUser(userID);
                lblQuizzes.Text = attempts.Count.ToString();

                var submissions = assignmentBLL.GetSubmissionsByStudent(userID);
                lblSubmissions.Text = submissions.Count.ToString();

                if (attempts.Count > 0)
                {
                    decimal avg = attempts.Average(a => a.Score);
                    lblAvgScore.Text = avg.ToString("F1") + "%";
                }
            }
            catch { }
        }

        private void LoadCourses(int userID)
        {
            try
            {
                CourseBLL courseBLL = new CourseBLL();
                List<Enrollment> enrollments = courseBLL.GetEnrollmentsByUser(userID);
                if (enrollments.Count > 0)
                {
                    rptCourses.DataSource = enrollments;
                    rptCourses.DataBind();
                }
                else
                {
                    pnlNoCourses.Visible = true;
                }
            }
            catch { }
        }

        private void LoadAnnouncements()
        {
            try
            {
                AnnouncementBLL announcementBLL = new AnnouncementBLL();
                rptAnnouncements.DataSource = announcementBLL.GetRecent(5);
                rptAnnouncements.DataBind();
            }
            catch { }
        }
    }
}
