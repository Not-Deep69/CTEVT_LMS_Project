using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class TutorManageLessons : Page
    {
        private int CourseID => int.TryParse(Request.QueryString["courseId"], out int id) ? id : 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (CourseID == 0) { Response.Redirect("~/Pages/Tutor/MyCourses.aspx"); return; }
            if (!IsPostBack) LoadData();
        }

        private void LoadData()
        {
            CourseBLL courseBLL = new CourseBLL();
            Course course = courseBLL.GetByID(CourseID);
            if (course == null || course.TutorID != (int)Session["CurrentUserID"])
            { Response.Redirect("~/Pages/Tutor/MyCourses.aspx"); return; }

            lblCourseName.Text = course.Title;
            LessonBLL lessonBLL = new LessonBLL();
            var lessons = lessonBLL.GetByCourse(CourseID);
            if (lessons.Count > 0)
            {
                rptLessons.DataSource = lessons; rptLessons.DataBind();
                ddlLesson.DataSource = lessons; ddlLesson.DataTextField = "Title"; ddlLesson.DataValueField = "LessonID"; ddlLesson.DataBind();
            }
            else { pnlNoLessons.Visible = true; }
        }

        protected void btnAddLesson_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                LessonBLL bll = new LessonBLL();
                bll.Create(new Lesson { CourseID = CourseID, Title = txtLessonTitle.Text.Trim(), Content = txtContent.Text.Trim(), VideoURL = txtVideoURL.Text.Trim() });
                txtLessonTitle.Text = ""; txtContent.Text = ""; txtVideoURL.Text = "";
                ShowMsg("Lesson added successfully!", true); LoadData();
            }
            catch (Exception ex) { ShowMsg("Error: " + ex.Message, false); }
        }

        protected void rptLessons_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteLesson")
            {
                LessonBLL bll = new LessonBLL();
                bll.Delete(int.Parse(e.CommandArgument.ToString()));
                ShowMsg("Lesson deleted.", true); LoadData();
            }
        }

        protected void btnUploadResource_Click(object sender, EventArgs e)
        {
            if (!fuResource.HasFile || string.IsNullOrWhiteSpace(txtResourceTitle.Text)) { ShowMsg("Select a file and enter a title.", false); return; }
            try
            {
                string path = FileHelper.SaveFile(fuResource.PostedFile, "Resources");
                LessonBLL bll = new LessonBLL();
                bll.AddResource(new Resource { LessonID = int.Parse(ddlLesson.SelectedValue), FileName = txtResourceTitle.Text.Trim(), FilePath = path });
                txtResourceTitle.Text = "";
                ShowMsg("Resource uploaded!", true);
            }
            catch (Exception ex) { ShowMsg("Error: " + ex.Message, false); }
        }

        private void ShowMsg(string m, bool ok) { lblMessage.Text = "<div class='alert " + (ok ? "alert-success" : "alert-danger") + "'>" + m + "</div>"; lblMessage.Visible = true; }
    }
}
