using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class TutorAnnouncements : Page
    {
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) LoadData(); }

        private void LoadData()
        {
            int userID = (int)Session["CurrentUserID"];
            AnnouncementBLL bll = new AnnouncementBLL();
            rptAnnouncements.DataSource = bll.GetByUser(userID);
            rptAnnouncements.DataBind();
        }

        protected void btnPost_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                int userID = (int)Session["CurrentUserID"];
                AnnouncementBLL bll = new AnnouncementBLL();
                bll.Create(new Announcement { UserID = userID, Title = txtTitle.Text.Trim(), Message = txtMessage.Text.Trim() });
                txtTitle.Text = ""; txtMessage.Text = "";
                ShowMsg("Announcement posted!", true); LoadData();
            }
            catch (Exception ex) { ShowMsg("Error: " + ex.Message, false); }
        }

        protected void rptAnnouncements_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteAnn")
            {
                AnnouncementBLL bll = new AnnouncementBLL();
                bll.Delete(int.Parse(e.CommandArgument.ToString()));
                ShowMsg("Deleted.", true); LoadData();
            }
        }

        private void ShowMsg(string m, bool ok) { lblMessage.Text = "<div class='alert " + (ok ? "alert-success" : "alert-danger") + "'>" + m + "</div>"; lblMessage.Visible = true; }
    }
}
