using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class TutorManageQuizzes : Page
    {
        private int CourseID => int.TryParse(Request.QueryString["courseId"], out int id) ? id : 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (CourseID == 0) { Response.Redirect("~/Pages/Tutor/MyCourses.aspx"); return; }
            if (!IsPostBack) LoadData();
        }

        private void LoadData()
        {
            CourseBLL courseBLL = new CourseBLL();
            Course course = courseBLL.GetByID(CourseID);
            if (course == null || course.TutorID != (int)Session["CurrentUserID"]) { Response.Redirect("~/Pages/Tutor/MyCourses.aspx"); return; }
            lblCourseName.Text = course.Title;

            QuizBLL quizBLL = new QuizBLL();
            var quizzes = quizBLL.GetByCourse(CourseID);
            if (quizzes.Count > 0) { rptQuizzes.DataSource = quizzes; rptQuizzes.DataBind(); pnlNoQuizzes.Visible = false; }
            else { pnlNoQuizzes.Visible = true; }
        }

        protected void btnCreateQuiz_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                QuizBLL bll = new QuizBLL();
                int quizID = bll.CreateQuiz(new Quiz { CourseID = CourseID, Title = txtQuizTitle.Text.Trim() });
                txtQuizTitle.Text = "";
                ShowMsg("Quiz created! Now add questions.", true);
                hdnQuizID.Value = quizID.ToString();
                pnlAddQuestion.Visible = true;
                LoadData();
            }
            catch (Exception ex) { ShowMsg("Error: " + ex.Message, false); }
        }

        protected void rptQuizzes_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int quizID = int.Parse(e.CommandArgument.ToString());
            QuizBLL bll = new QuizBLL();

            if (e.CommandName == "ManageQ")
            {
                Quiz quiz = bll.GetByID(quizID);
                lblQuizTitle.Text = quiz?.Title;
                var questions = bll.GetQuestionsWithOptions(quizID);
                rptQuestions.DataSource = questions;
                rptQuestions.DataBind();
                pnlQuestions.Visible = true;
                hdnQuizID.Value = quizID.ToString();
                pnlAddQuestion.Visible = true;
            }
            else if (e.CommandName == "DeleteQuiz")
            {
                bll.DeleteQuiz(quizID);
                ShowMsg("Quiz deleted.", true);
                pnlQuestions.Visible = false;
                pnlAddQuestion.Visible = false;
                LoadData();
            }
        }

        protected void btnAddQuestion_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtQuestion.Text)) { ShowMsg("Enter question text.", false); return; }

            string[] optTexts = { txtOpt1.Text.Trim(), txtOpt2.Text.Trim(), txtOpt3.Text.Trim(), txtOpt4.Text.Trim() };
            bool[] isCorrect = { rbCorrect1.Checked, rbCorrect2.Checked, rbCorrect3.Checked, rbCorrect4.Checked };

            // Need at least 2 options
            int filled = 0;
            foreach (string o in optTexts) if (!string.IsNullOrEmpty(o)) filled++;
            if (filled < 2) { ShowMsg("Provide at least 2 options.", false); return; }

            try
            {
                int quizID = int.Parse(hdnQuizID.Value);
                QuizBLL bll = new QuizBLL();
                int qID = bll.AddQuestion(new Question { QuizID = quizID, QuestionText = txtQuestion.Text.Trim() });

                for (int i = 0; i < 4; i++)
                {
                    if (!string.IsNullOrEmpty(optTexts[i]))
                    {
                        bll.AddOption(new QuestionOption { QuestionID = qID, OptionText = optTexts[i], IsCorrect = isCorrect[i] });
                    }
                }

                txtQuestion.Text = ""; txtOpt1.Text = ""; txtOpt2.Text = ""; txtOpt3.Text = ""; txtOpt4.Text = "";
                rbCorrect1.Checked = true; rbCorrect2.Checked = false; rbCorrect3.Checked = false; rbCorrect4.Checked = false;
                ShowMsg("Question added!", true);

                // Refresh questions
                var questions = bll.GetQuestionsWithOptions(quizID);
                rptQuestions.DataSource = questions; rptQuestions.DataBind();
                pnlQuestions.Visible = true;
                lblQuizTitle.Text = bll.GetByID(quizID)?.Title;
                LoadData();
            }
            catch (Exception ex) { ShowMsg("Error: " + ex.Message, false); }
        }

        private void ShowMsg(string m, bool ok) { lblMessage.Text = "<div class='alert " + (ok ? "alert-success" : "alert-danger") + "'>" + m + "</div>"; lblMessage.Visible = true; }
    }
}
