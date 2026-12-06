using System;
using System.Web.UI;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class LoginPage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // If already logged in, redirect to dashboard
            if (Session["CurrentUserID"] != null)
            {
                RedirectToDashboard();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                AuthBLL authBLL = new AuthBLL();
                User user = authBLL.Login(txtEmail.Text.Trim(), txtPassword.Text);

                if (user != null)
                {
                    // Set session variables
                    Session["CurrentUserID"] = user.UserID;
                    Session["CurrentRole"] = user.RoleName;
                    Session["CurrentUserName"] = user.Name;
                    Session["CurrentEmail"] = user.Email;

                    // Redirect based on role
                    RedirectToDashboard();
                }
                else
                {
                    ShowError("Invalid email or password. Please try again.");
                }
            }
            catch (Exception ex)
            {
                ShowError("An error occurred: " + ex.Message);
            }
        }

        private void RedirectToDashboard()
        {
            string role = Session["CurrentRole"]?.ToString() ?? "";
            switch (role)
            {
                case "Admin":
                    Response.Redirect("~/Pages/Admin/Dashboard.aspx");
                    break;
                case "Tutor":
                    Response.Redirect("~/Pages/Tutor/Dashboard.aspx");
                    break;
                case "Student":
                    Response.Redirect("~/Pages/Student/Dashboard.aspx");
                    break;
                default:
                    Response.Redirect("~/Default.aspx");
                    break;
            }
        }

        private void ShowError(string message)
        {
            pnlError.Visible = true;
            lblError.Text = message;
        }
    }
}
