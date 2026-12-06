using System;
using System.Collections.Generic;
using System.Web.UI;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class StudentLessonView : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadContent();
        }

        private void LoadContent()
        {
            int courseID;
            if (!int.TryParse(Request.QueryString["courseId"], out courseID))
            {
                pnlLesson.Visible = false;
                pnlError.Visible = true;
                return;
            }

            int userID = (int)Session["CurrentUserID"];
            CourseBLL courseBLL = new CourseBLL();

            // Verify enrollment
            if (!courseBLL.IsEnrolled(userID, courseID))
            {
                pnlLesson.Visible = false;
                pnlError.Visible = true;
                return;
            }

            LessonBLL lessonBLL = new LessonBLL();
            List<Lesson> lessons = lessonBLL.GetByCourse(courseID);
            Course course = courseBLL.GetByID(courseID);

            int lessonID;
            if (!int.TryParse(Request.QueryString["lessonId"], out lessonID))
            {
                // Show lesson selection view
                pnlLesson.Visible = false;
                pnlSelectLesson.Visible = true;
                lblCourseTitle2.Text = course?.Title ?? "Course";
                rptAllLessons.DataSource = lessons;
                rptAllLessons.DataBind();
                return;
            }

            // Load specific lesson
            Lesson lesson = lessonBLL.GetByID(lessonID);
            if (lesson == null || lesson.CourseID != courseID)
            {
                pnlLesson.Visible = false;
                pnlError.Visible = true;
                return;
            }

            // Set lesson info
            lblCourseName.Text = course?.Title ?? "";
            lblLessonTitle.Text = lesson.Title;
            lblTitle.Text = lesson.Title;
            litContent.Text = lesson.Content?.Replace("\n", "<br/>") ?? "";

            // Video
            if (!string.IsNullOrEmpty(lesson.VideoURL))
            {
                pnlVideo.Visible = true;
                string videoUrl = lesson.VideoURL;
                // Convert YouTube URLs to embed format
                if (videoUrl.Contains("youtube.com/watch?v="))
                    videoUrl = videoUrl.Replace("youtube.com/watch?v=", "youtube.com/embed/");
                else if (videoUrl.Contains("youtu.be/"))
                    videoUrl = videoUrl.Replace("youtu.be/", "youtube.com/embed/");
                iframeVideo.Attributes["src"] = videoUrl;
            }

            // Lesson sidebar list
            rptLessonList.DataSource = lessons;
            rptLessonList.DataBind();

            // Resources
            List<Resource> resources = lessonBLL.GetResources(lessonID);
            if (resources.Count > 0)
            {
                rptResources.DataSource = resources;
                rptResources.DataBind();
            }
            else
            {
                pnlNoResources.Visible = true;
            }
        }
    }
}
