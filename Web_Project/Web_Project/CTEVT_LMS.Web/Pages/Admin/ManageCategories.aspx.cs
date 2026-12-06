using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class AdminManageCategories : Page
    {
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) LoadData(); }

        private void LoadData() { gvCategories.DataSource = new CourseBLL().GetAllCategories(); gvCategories.DataBind(); }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                CourseBLL bll = new CourseBLL();
                bll.CreateCategory(txtCategory.Text.Trim());
                txtCategory.Text = "";
                ShowMsg("Category added!", true); LoadData();
            }
            catch (Exception ex) { ShowMsg("Error: " + ex.Message, false); }
        }

        protected void gvCategories_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteCat")
            {
                try
                {
                    new CourseBLL().DeleteCategory(int.Parse(e.CommandArgument.ToString()));
                    ShowMsg("Deleted.", true); LoadData();
                }
                catch (Exception ex) { ShowMsg("Cannot delete: " + ex.Message, false); }
            }
        }

        private void ShowMsg(string m, bool ok) { lblMessage.Text = "<div class='alert " + (ok ? "alert-success" : "alert-danger") + "'>" + m + "</div>"; lblMessage.Visible = true; }
    }
}
