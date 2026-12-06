using System;
using System.Web.UI;

namespace CTEVT_LMS.Web
{
    public partial class TutorMaster : MasterPage
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session["CurrentUserID"] == null ||
                Session["CurrentRole"] == null ||
                Session["CurrentRole"].ToString() != "Tutor")
            {
                Response.Redirect("~/Pages/Account/Login.aspx");
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string name = Session["CurrentUserName"]?.ToString() ?? "Tutor";
                lblUserName.Text = name;
                lblInitial.Text = name.Length > 0 ? name[0].ToString().ToUpper() : "T";
            }
        }
    }
}
