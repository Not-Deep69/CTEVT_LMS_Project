using System;
using System.Web.UI;

namespace CTEVT_LMS.Web
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["CurrentUserID"] != null)
            {
                // User is logged in — show user info, hide auth buttons
                pnlAuthButtons.Visible = false;
                pnlUserInfo.Visible = true;
                lblWelcome.Text = "<i class='bi bi-person-circle me-1'></i>" + Session["CurrentUserName"];

                // Set dashboard link based on role
                string role = Session["CurrentRole"]?.ToString() ?? "";
                switch (role)
                {
                    case "Admin":
                        lnkDashboard.NavigateUrl = "~/Pages/Admin/Dashboard.aspx";
                        break;
                    case "Tutor":
                        lnkDashboard.NavigateUrl = "~/Pages/Tutor/Dashboard.aspx";
                        break;
                    case "Student":
                        lnkDashboard.NavigateUrl = "~/Pages/Student/Dashboard.aspx";
                        break;
                    default:
                        lnkDashboard.NavigateUrl = "~/Default.aspx";
                        break;
                }
            }
            else
            {
                // User is not logged in — show auth buttons
                pnlAuthButtons.Visible = true;
                pnlUserInfo.Visible = false;
            }
        }
    }
}
