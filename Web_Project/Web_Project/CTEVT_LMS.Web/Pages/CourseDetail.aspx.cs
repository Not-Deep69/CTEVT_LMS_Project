using System;
using System.Collections.Generic;
using System.Web.UI;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class CourseDetailPage : Page
    {
        private int _courseID;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!int.TryParse(Request.QueryString["id"], out _courseID))
            {
                pnlCourse.Visible = false;
                pnlNotFound.Visible = true;
                return;
            }

            if (!IsPostBack)
            {
                LoadCourse();
            }
        }

        private void LoadCourse()
        {
            try
            {
                CourseBLL courseBLL = new CourseBLL();
                Course course = courseBLL.GetByID(_courseID);

                if (course == null)
                {
                    pnlCourse.Visible = false;
                    pnlNotFound.Visible = true;
                    return;
                }

                // Populate course info
                lblTitle.Text = course.Title;
                lblBreadcrumb.Text = course.Title;
                lblCategory.Text = course.CategoryName;
                lblTutor.Text = course.TutorName;
                lblDescription.Text = course.Description;
                lblEnrolled.Text = course.EnrollmentCount.ToString();
                lblLessonCount.Text = course.LessonCount.ToString();

                // Load lessons
                LessonBLL lessonBLL = new LessonBLL();
                List<Lesson> lessons = lessonBLL.GetByCourse(_courseID);
                rptLessons.DataSource = lessons;
                rptLessons.DataBind();
                pnlNoLessons.Visible = lessons.Count == 0;

                // Enrollment state
                if (Session["CurrentUserID"] != null)
                {
                    int userID = (int)Session["CurrentUserID"];
                    string role = Session["CurrentRole"]?.ToString();

                    if (role == "Student")
                    {
                        bool enrolled = courseBLL.IsEnrolled(userID, _courseID);
                        pnlEnrollBtn.Visible = !enrolled;
                        pnlAlreadyEnrolled.Visible = enrolled;
                        pnlLoginPrompt.Visible = false;
                        lnkGoToCourse.NavigateUrl = "~/Pages/Student/MyCourses.aspx";
                    }
                    else
                    {
                        // Tutors/Admins can't enroll
                        pnlEnrollBtn.Visible = false;
                        pnlAlreadyEnrolled.Visible = false;
                        pnlLoginPrompt.Visible = false;
                    }
                }
                else
                {
                    // Not logged in — show login prompt
                    pnlEnrollBtn.Visible = false;
                    pnlAlreadyEnrolled.Visible = false;
                    pnlLoginPrompt.Visible = true;
                }
            }
            catch (Exception ex)
            {
                pnlCourse.Visible = false;
                pnlNotFound.Visible = true;
                System.Diagnostics.Debug.WriteLine("CourseDetail Error: " + ex.Message);
            }
        }

        protected void btnEnroll_Click(object sender, EventArgs e)
        {
            if (Session["CurrentUserID"] == null)
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
                return;
            }

            try
            {
                int userID = (int)Session["CurrentUserID"];
                CourseBLL courseBLL = new CourseBLL();
                bool success = courseBLL.Enroll(userID, _courseID);

                if (success)
                {
                    // Refresh the page to show enrolled state
                    Response.Redirect(Request.RawUrl);
                }
                else
                {
                    lblEnrollError.Text = "You are already enrolled in this course.";
                    lblEnrollError.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblEnrollError.Text = "Enrollment failed: " + ex.Message;
                lblEnrollError.Visible = true;
            }
        }
    }
}
