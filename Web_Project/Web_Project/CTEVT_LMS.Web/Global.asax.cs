using System;
using System.Web;

namespace CTEVT_LMS.Web
{
    public class Global : HttpApplication
    {
        void Application_Start(object sender, EventArgs e)
        {
            // Application startup logic
        }

        void Application_Error(object sender, EventArgs e)
        {
            // Global error handling
            Exception ex = Server.GetLastError();
            if (ex != null)
            {
                // Log the error (can be extended with file/DB logging)
                System.Diagnostics.Debug.WriteLine("Application Error: " + ex.Message);
            }
        }

        void Session_Start(object sender, EventArgs e)
        {
            // Initialize session variables
            Session["CurrentUserID"] = null;
            Session["CurrentRole"] = null;
            Session["CurrentUserName"] = null;
        }

        void Session_End(object sender, EventArgs e)
        {
            // Cleanup when session ends
        }

        void Application_End(object sender, EventArgs e)
        {
            // Application shutdown cleanup
        }
    }
}
