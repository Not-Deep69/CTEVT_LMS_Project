using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class StudentTakeQuiz : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadQuiz();
        }

        private void LoadQuiz()
        {
            int quizID;
            if (!int.TryParse(Request.QueryString["quizId"], out quizID))
            {
                ShowNotFound();
                return;
            }

            int userID = (int)Session["CurrentUserID"];
            QuizBLL quizBLL = new QuizBLL();

            // Check if already attempted
            if (quizBLL.HasAttempted(userID, quizID))
            {
                ShowNotFound();
                return;
            }

            Quiz quiz = quizBLL.GetByID(quizID);
            if (quiz == null)
            {
                ShowNotFound();
                return;
            }

            List<Question> questions = quizBLL.GetQuestionsWithOptions(quizID);
            if (questions.Count == 0)
            {
                ShowNotFound();
                return;
            }

            lblQuizTitle.Text = quiz.Title;
            lblCourseName.Text = quiz.CourseName;
            rptQuestions.DataSource = questions;
            rptQuestions.DataBind();
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int quizID;
            if (!int.TryParse(Request.QueryString["quizId"], out quizID)) return;

            int userID = (int)Session["CurrentUserID"];
            Dictionary<int, int> selectedOptions = new Dictionary<int, int>();

            foreach (RepeaterItem item in rptQuestions.Items)
            {
                HiddenField hdnQID = (HiddenField)item.FindControl("hdnQuestionID");
                RadioButtonList rbl = (RadioButtonList)item.FindControl("rblOptions");

                if (hdnQID != null && rbl != null && !string.IsNullOrEmpty(rbl.SelectedValue))
                {
                    int questionID = int.Parse(hdnQID.Value);
                    int optionID = int.Parse(rbl.SelectedValue);
                    selectedOptions[questionID] = optionID;
                }
            }

            try
            {
                QuizBLL quizBLL = new QuizBLL();
                decimal score = quizBLL.TakeQuiz(userID, quizID, selectedOptions);

                pnlQuiz.Visible = false;
                pnlResult.Visible = true;
                lblScore.Text = score.ToString("F1") + "%";
            }
            catch (Exception ex)
            {
                lblError.Text = ex.Message;
                lblError.Visible = true;
            }
        }

        private void ShowNotFound()
        {
            pnlQuiz.Visible = false;
            pnlNotFound.Visible = true;
        }
    }
}
