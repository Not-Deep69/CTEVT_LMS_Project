using System;
using System.Web.UI;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class TutorCreateCourse : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CourseBLL bll = new CourseBLL();
                ddlCategory.DataSource = bll.GetAllCategories();
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "CategoryID";
                ddlCategory.DataBind();
            }
        }

        protected void btnCreate_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                int userID = (int)Session["CurrentUserID"];
                CourseBLL bll = new CourseBLL();
                int courseID = bll.CreateCourse(new Course
                {
                    TutorID = userID,
                    CategoryID = int.Parse(ddlCategory.SelectedValue),
                    Title = txtTitle.Text.Trim(),
                    Description = txtDescription.Text.Trim(),
                    Status = "Active"
                });
                Response.Redirect("~/Pages/Tutor/ManageLessons.aspx?courseId=" + courseID);
            }
            catch (Exception ex)
            {
                lblMessage.Text = "<div class='alert alert-danger'>Error: " + ex.Message + "</div>";
                lblMessage.Visible = true;
            }
        }
    }
}
