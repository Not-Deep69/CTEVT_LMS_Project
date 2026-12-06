using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class AdminAnnouncements : Page
    {
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) LoadData(); }

        private void LoadData() { rptAnnouncements.DataSource = new AnnouncementBLL().GetAll(); rptAnnouncements.DataBind(); }

        protected void btnPost_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                int userID = (int)Session["CurrentUserID"];
                new AnnouncementBLL().Create(new Announcement { UserID = userID, Title = txtTitle.Text.Trim(), Message = txtMsg.Text.Trim() });
                txtTitle.Text = ""; txtMsg.Text = "";
                ShowMsg("Posted!", true); LoadData();
            }
            catch (Exception ex) { ShowMsg(ex.Message, false); }
        }

        protected void rptAnnouncements_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Del") { new AnnouncementBLL().Delete(int.Parse(e.CommandArgument.ToString())); ShowMsg("Deleted.", true); LoadData(); }
        }

        private void ShowMsg(string m, bool ok) { lblMessage.Text = "<div class='alert " + (ok ? "alert-success" : "alert-danger") + "'>" + m + "</div>"; lblMessage.Visible = true; }
    }
}
