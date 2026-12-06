using System;
using System.Web.UI;
using CTEVT_LMS.BLL;

namespace CTEVT_LMS.Web
{
    public partial class AdminDashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UserBLL userBLL = new UserBLL();
                CourseBLL courseBLL = new CourseBLL();

                lblUsers.Text = userBLL.GetAll().Count.ToString();
                lblCourses.Text = courseBLL.GetCount().ToString();
                lblEnrollments.Text = courseBLL.GetEnrollmentCount().ToString();
                lblCategories.Text = courseBLL.GetAllCategories().Count.ToString();

                rptUsers.DataSource = userBLL.GetRecent(5);
                rptUsers.DataBind();
                rptCourses.DataSource = courseBLL.GetActive();
                rptCourses.DataBind();
            }
        }
    }
}
