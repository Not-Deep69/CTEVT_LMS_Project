using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using CTEVT_LMS.BLL;

namespace CTEVT_LMS.Web
{
    public partial class AdminManageUsers : Page
    {
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) LoadUsers(); }

        private void LoadUsers()
        {
            UserBLL bll = new UserBLL();
            gvUsers.DataSource = bll.GetAll();
            gvUsers.DataBind();
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int userID = int.Parse(e.CommandArgument.ToString());
            UserBLL bll = new UserBLL();
            if (e.CommandName == "Deactivate") { bll.SetActive(userID, false); ShowMsg("User deactivated.", true); }
            else if (e.CommandName == "Activate") { bll.SetActive(userID, true); ShowMsg("User activated.", true); }
            LoadUsers();
        }

        private void ShowMsg(string m, bool ok) { lblMessage.Text = "<div class='alert " + (ok ? "alert-success" : "alert-danger") + "'>" + m + "</div>"; lblMessage.Visible = true; }
    }
}
