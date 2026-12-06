using System;
using System.Web.UI;

namespace CTEVT_LMS.Web
{
    public partial class LogoutPage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Clear all session data
            Session.Clear();
            Session.Abandon();

            // Redirect to homepage
            Response.Redirect("~/Default.aspx");
        }
    }
}
