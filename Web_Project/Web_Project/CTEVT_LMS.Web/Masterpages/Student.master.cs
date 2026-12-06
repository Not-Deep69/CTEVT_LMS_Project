using System;
using System.Web.UI;

namespace CTEVT_LMS.Web
{
    public partial class StudentMaster : MasterPage
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            // Protect student pages — redirect if not logged in as Student
            if (Session["CurrentUserID"] == null ||
                Session["CurrentRole"] == null ||
                Session["CurrentRole"].ToString() != "Student")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string name = Session["CurrentUserName"]?.ToString() ?? "Student";
                lblUserName.Text = name;
                lblInitial.Text = name.Length > 0 ? name[0].ToString().ToUpper() : "S";
            }
        }
    }
}
