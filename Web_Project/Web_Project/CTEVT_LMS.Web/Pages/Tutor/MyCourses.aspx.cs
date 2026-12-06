using System;
using System.Web.UI;
using CTEVT_LMS.BLL;

namespace CTEVT_LMS.Web
{
    public partial class TutorMyCourses : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int userID = (int)Session["CurrentUserID"];
                CourseBLL bll = new CourseBLL();
                var courses = bll.GetByTutor(userID);
                if (courses.Count > 0) { rptCourses.DataSource = courses; rptCourses.DataBind(); }
                else { pnlEmpty.Visible = true; }
            }
        }
    }
}
