using System;
using System.Collections.Generic;
using System.Web.UI;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class StudentQuizzes : Page
    {
        private Dictionary<int, QuizAttempt> _attempts;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadQuizzes();
        }

        private void LoadQuizzes()
        {
            int userID = (int)Session["CurrentUserID"];
            QuizBLL quizBLL = new QuizBLL();

            // Cache attempts
            var attemptList = quizBLL.GetAttemptsByUser(userID);
            _attempts = new Dictionary<int, QuizAttempt>();
            foreach (var a in attemptList) _attempts[a.QuizID] = a;

            List<Quiz> quizzes = quizBLL.GetByStudentCourses(userID);
            gvQuizzes.DataSource = quizzes;
            gvQuizzes.DataBind();
        }

        private QuizAttempt GetAttempt(int quizID)
        {
            if (_attempts == null)
            {
                int userID = (int)Session["CurrentUserID"];
                QuizBLL bll = new QuizBLL();
                return bll.GetAttempt(userID, quizID);
            }
            QuizAttempt att;
            _attempts.TryGetValue(quizID, out att);
            return att;
        }

        protected bool HasAttempted(int quizID) => GetAttempt(quizID) != null;

        protected string GetQuizStatus(int quizID)
        {
            QuizAttempt att = GetAttempt(quizID);
            if (att == null) return "<span class='badge bg-warning text-dark'>Not Attempted</span>";
            return "<span class='badge bg-success'>Score: " + att.Score.ToString("F1") + "%</span>";
        }

        protected string GetQuizAction(int quizID, int questionCount)
        {
            if (questionCount == 0) return "#";
            if (HasAttempted(quizID))
                return ResolveUrl("~/Pages/Student/Progress.aspx");
            return ResolveUrl("~/Pages/Student/TakeQuiz.aspx?quizId=" + quizID);
        }
    }
}
