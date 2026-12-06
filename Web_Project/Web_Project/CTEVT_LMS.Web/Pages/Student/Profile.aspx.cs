using System;
using System.Web.UI;
using CTEVT_LMS.BLL;

namespace CTEVT_LMS.Web
{
    public partial class StudentProfile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadProfile();
        }

        private void LoadProfile()
        {
            int userID = (int)Session["CurrentUserID"];
            UserBLL userBLL = new UserBLL();
            var user = userBLL.GetByID(userID);
            if (user != null)
            {
                txtName.Text = user.Name;
                txtEmail.Text = user.Email;
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                int userID = (int)Session["CurrentUserID"];
                UserBLL userBLL = new UserBLL();
                bool result = userBLL.UpdateProfile(userID, txtName.Text.Trim(), txtEmail.Text.Trim());
                if (result)
                {
                    Session["CurrentUserName"] = txtName.Text.Trim();
                    Session["CurrentEmail"] = txtEmail.Text.Trim();
                    ShowMessage("Profile updated successfully!", true);
                }
                else
                {
                    ShowMessage("Email may already be in use by another account.", false);
                }
            }
            catch (Exception ex) { ShowMessage("Error: " + ex.Message, false); }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                int userID = (int)Session["CurrentUserID"];
                AuthBLL authBLL = new AuthBLL();
                bool result = authBLL.ChangePassword(userID, txtOldPassword.Text, txtNewPassword.Text);
                if (result)
                {
                    ShowMessage("Password changed successfully!", true);
                    txtOldPassword.Text = "";
                    txtNewPassword.Text = "";
                    txtConfirm.Text = "";
                }
                else
                {
                    ShowMessage("Current password is incorrect.", false);
                }
            }
            catch (Exception ex) { ShowMessage("Error: " + ex.Message, false); }
        }

        private void ShowMessage(string msg, bool success)
        {
            lblMessage.Text = "<div class='alert " + (success ? "alert-success" : "alert-danger") + "'>" + msg + "</div>";
            lblMessage.Visible = true;
        }
    }
}
