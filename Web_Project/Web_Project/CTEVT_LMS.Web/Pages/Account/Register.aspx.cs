using System;
using System.Web.UI;
using CTEVT_LMS.BLL;

namespace CTEVT_LMS.Web
{
    public partial class RegisterPage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["CurrentUserID"] != null)
            {
                Response.Redirect("~/Default.aspx");
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                AuthBLL authBLL = new AuthBLL();
                int roleID = int.Parse(ddlRole.SelectedValue);

                int result = authBLL.Register(
                    txtName.Text.Trim(),
                    txtEmail.Text.Trim(),
                    txtPassword.Text,
                    roleID);

                if (result > 0)
                {
                    pnlSuccess.Visible = true;
                    pnlError.Visible = false;
                    lblSuccess.Text = "Account created successfully! <a href='Login.aspx'>Click here to login</a>.";

                    // Clear form
                    txtName.Text = "";
                    txtEmail.Text = "";
                    txtPassword.Text = "";
                    txtConfirm.Text = "";
                }
                else
                {
                    ShowError("An account with this email already exists.");
                }
            }
            catch (ArgumentException ex)
            {
                ShowError(ex.Message);
            }
            catch (Exception ex)
            {
                ShowError("An error occurred: " + ex.Message);
            }
        }

        private void ShowError(string message)
        {
            pnlError.Visible = true;
            pnlSuccess.Visible = false;
            lblError.Text = message;
        }
    }
}
