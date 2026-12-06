using System;
using System.Collections.Generic;
using System.Web.UI;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class StudentMyCourses : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int userID = (int)Session["CurrentUserID"];
                CourseBLL courseBLL = new CourseBLL();
                List<Enrollment> enrollments = courseBLL.GetEnrollmentsByUser(userID);

                if (enrollments.Count > 0)
                {
                    rptCourses.DataSource = enrollments;
                    rptCourses.DataBind();
                }
                else
                {
                    pnlEmpty.Visible = true;
                }
            }
        }
    }
}
