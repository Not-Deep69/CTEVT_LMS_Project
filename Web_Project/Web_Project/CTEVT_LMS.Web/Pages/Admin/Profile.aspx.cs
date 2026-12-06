using System;
using System.Web.UI;
using CTEVT_LMS.BLL;

namespace CTEVT_LMS.Web
{
    public partial class AdminProfile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) { var u = new UserBLL().GetByID((int)Session["CurrentUserID"]); if (u != null) { txtName.Text = u.Name; txtEmail.Text = u.Email; } }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                bool ok = new UserBLL().UpdateProfile((int)Session["CurrentUserID"], txtName.Text.Trim(), txtEmail.Text.Trim());
                if (ok) { Session["CurrentUserName"] = txtName.Text.Trim(); ShowMsg("Updated!", true); } else ShowMsg("Email in use.", false);
            }
            catch (Exception ex) { ShowMsg(ex.Message, false); }
        }

        protected void btnChangePw_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                bool ok = new AuthBLL().ChangePassword((int)Session["CurrentUserID"], txtOld.Text, txtNew.Text);
                if (ok) { ShowMsg("Password changed!", true); txtOld.Text = ""; txtNew.Text = ""; txtConfirm.Text = ""; } else ShowMsg("Wrong current password.", false);
            }
            catch (Exception ex) { ShowMsg(ex.Message, false); }
        }

        private void ShowMsg(string m, bool ok) { lblMessage.Text = "<div class='alert " + (ok ? "alert-success" : "alert-danger") + "'>" + m + "</div>"; lblMessage.Visible = true; }
    }
}
