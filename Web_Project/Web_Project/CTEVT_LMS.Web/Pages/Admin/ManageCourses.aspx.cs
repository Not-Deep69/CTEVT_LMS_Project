using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using CTEVT_LMS.BLL;

namespace CTEVT_LMS.Web
{
    public partial class AdminManageCourses : Page
    {
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) LoadData(); }

        private void LoadData() { gvCourses.DataSource = new CourseBLL().GetAll(); gvCourses.DataBind(); }

        protected void gvCourses_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());
            CourseBLL bll = new CourseBLL();
            if (e.CommandName == "Disable") { bll.SetStatus(id, false); ShowMsg("Course disabled.", true); }
            else if (e.CommandName == "Enable") { bll.SetStatus(id, true); ShowMsg("Course enabled.", true); }
            LoadData();
        }

        private void ShowMsg(string m, bool ok) { lblMessage.Text = "<div class='alert " + (ok ? "alert-success" : "alert-danger") + "'>" + m + "</div>"; lblMessage.Visible = true; }
    }
}
