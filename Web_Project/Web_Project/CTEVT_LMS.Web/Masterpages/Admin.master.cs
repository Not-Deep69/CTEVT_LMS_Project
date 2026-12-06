using System;
using System.Web.UI;

namespace CTEVT_LMS.Web
{
    public partial class AdminMaster : MasterPage
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session["CurrentUserID"] == null ||
                Session["CurrentRole"] == null ||
                Session["CurrentRole"].ToString() != "Admin")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string name = Session["CurrentUserName"]?.ToString() ?? "Admin";
                lblUserName.Text = name;
                lblInitial.Text = name.Length > 0 ? name[0].ToString().ToUpper() : "A";
            }
        }
    }
}
