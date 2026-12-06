using System;
using System.Web.UI;
using CTEVT_LMS.BLL;

namespace CTEVT_LMS.Web
{
    public partial class StudentProgress : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int userID = (int)Session["CurrentUserID"];

                QuizBLL quizBLL = new QuizBLL();
                gvQuizScores.DataSource = quizBLL.GetAttemptsByUser(userID);
                gvQuizScores.DataBind();

                AssignmentBLL assignmentBLL = new AssignmentBLL();
                gvAssignments.DataSource = assignmentBLL.GetSubmissionsByStudent(userID);
                gvAssignments.DataBind();
            }
        }
    }
}
