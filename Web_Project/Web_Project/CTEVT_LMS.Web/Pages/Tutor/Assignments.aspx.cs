using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class TutorAssignments : Page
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
            if (course == null || course.TutorID != (int)Session["CurrentUserID"]) { Response.Redirect("~/Pages/Tutor/MyCourses.aspx"); return; }
            lblCourseName.Text = course.Title;

            AssignmentBLL bll = new AssignmentBLL();
            gvAssignments.DataSource = bll.GetByCourse(CourseID);
            gvAssignments.DataBind();
        }

        protected void btnCreateAssignment_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                AssignmentBLL bll = new AssignmentBLL();
                DateTime deadline;
                DateTime.TryParse(txtDeadline.Text, out deadline);
                if (deadline == default(DateTime)) deadline = DateTime.Now.AddDays(7);

                bll.Create(new Assignment { CourseID = CourseID, Title = txtTitle.Text.Trim(), Description = txtDesc.Text.Trim(), Deadline = deadline });
                txtTitle.Text = ""; txtDesc.Text = ""; txtDeadline.Text = "";
                ShowMsg("Assignment created!", true); LoadData();
            }
            catch (Exception ex) { ShowMsg("Error: " + ex.Message, false); }
        }

        protected void gvAssignments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewSubs")
            {
                int assignmentID = int.Parse(e.CommandArgument.ToString());
                AssignmentBLL bll = new AssignmentBLL();
                Assignment a = bll.GetByID(assignmentID);
                lblAssignmentTitle.Text = a?.Title;
                gvSubmissions.DataSource = bll.GetSubmissionsByAssignment(assignmentID);
                gvSubmissions.DataBind();
                pnlSubmissions.Visible = true;
                pnlGrade.Visible = false;
            }
        }

        protected void gvSubmissions_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Grade")
            {
                hdnSubmissionID.Value = e.CommandArgument.ToString();
                pnlGrade.Visible = true;
            }
        }

        protected void btnSaveGrade_Click(object sender, EventArgs e)
        {
            try
            {
                int subID = int.Parse(hdnSubmissionID.Value);
                decimal marks = decimal.Parse(txtMarks.Text);
                AssignmentBLL bll = new AssignmentBLL();
                bll.Grade(subID, marks, txtFeedback.Text.Trim());
                txtMarks.Text = ""; txtFeedback.Text = "";
                pnlGrade.Visible = false;
                ShowMsg("Grade saved!", true);
                // Refresh submissions
                gvAssignments_RowCommand(null, new GridViewCommandEventArgs(null, new CommandEventArgs("ViewSubs", ViewState["lastAssignment"])));
            }
            catch (Exception ex) { ShowMsg("Error: " + ex.Message, false); }
        }

        private void ShowMsg(string m, bool ok) { lblMessage.Text = "<div class='alert " + (ok ? "alert-success" : "alert-danger") + "'>" + m + "</div>"; lblMessage.Visible = true; }
    }
}
