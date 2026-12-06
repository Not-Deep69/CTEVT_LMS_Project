using System;
using System.Collections.Generic;
using System.Web.UI;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class BrowseCoursesPage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadCourses();
            }
        }

        private void LoadCategories()
        {
            try
            {
                CourseBLL courseBLL = new CourseBLL();
                List<Category> categories = courseBLL.GetAllCategories();
                ddlCategory.DataSource = categories;
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "CategoryID";
                ddlCategory.DataBind();
            }
            catch { }
        }

        private void LoadCourses()
        {
            try
            {
                CourseBLL courseBLL = new CourseBLL();
                List<Course> courses;

                string keyword = txtSearch.Text.Trim();
                int categoryID = int.Parse(ddlCategory.SelectedValue);

                if (!string.IsNullOrEmpty(keyword))
                {
                    courses = courseBLL.Search(keyword);
                }
                else if (categoryID > 0)
                {
                    courses = courseBLL.GetByCategory(categoryID);
                }
                else
                {
                    courses = courseBLL.GetActive();
                }

                rptCourses.DataSource = courses;
                rptCourses.DataBind();

                lblResultCount.Text = courses.Count + " course(s) found";
                pnlEmpty.Visible = courses.Count == 0;
            }
            catch (Exception ex)
            {
                lblResultCount.Text = "Error loading courses: " + ex.Message;
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadCourses();
        }
    }
}
