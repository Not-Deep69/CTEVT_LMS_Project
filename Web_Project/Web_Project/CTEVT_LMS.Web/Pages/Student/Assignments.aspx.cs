using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using CTEVT_LMS.BLL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.Web
{
    public partial class StudentAssignments : Page
    {
        private Dictionary<int, Submission> _submissions;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAssignments();
            }
        }

        private void LoadAssignments()
        {
            int userID = (int)Session["CurrentUserID"];
            AssignmentBLL bll = new AssignmentBLL();

            // Cache submissions for this student
            List<Submission> subs = bll.GetSubmissionsByStudent(userID);
            _submissions = new Dictionary<int, Submission>();
            foreach (var s in subs) _submissions[s.AssignmentID] = s;
            ViewState["SubmissionKeys"] = new List<int>(_submissions.Keys);

            List<Assignment> assignments = bll.GetByStudentCourses(userID);
            gvAssignments.DataSource = assignments;
            gvAssignments.DataBind();
        }

        private Submission GetStudentSubmission(int assignmentID)
        {
            if (_submissions == null)
            {
                int userID = (int)Session["CurrentUserID"];
                AssignmentBLL bll = new AssignmentBLL();
                return bll.GetStudentSubmission(userID, assignmentID);
            }
            Submission sub;
            _submissions.TryGetValue(assignmentID, out sub);
            return sub;
        }

        protected string GetSubmissionStatus(int assignmentID)
        {
            Submission sub = GetStudentSubmission(assignmentID);
            if (sub == null)
                return "<span class='badge bg-warning text-dark'>Pending</span>";
            if (sub.Marks.HasValue)
                return "<span class='badge bg-success'>Graded: " + sub.Marks.Value.ToString("F1") + "</span>";
            return "<span class='badge bg-info text-dark'>Submitted</span>";
        }

        protected bool CanSubmit(int assignmentID)
        {
            return GetStudentSubmission(assignmentID) == null;
        }

        protected bool HasSubmission(int assignmentID)
        {
            return GetStudentSubmission(assignmentID) != null;
        }

        protected void gvAssignments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int assignmentID = int.Parse(e.CommandArgument.ToString());

            if (e.CommandName == "SubmitFile")
            {
                AssignmentBLL bll = new AssignmentBLL();
                Assignment assignment = bll.GetByID(assignmentID);
                pnlUpload.Visible = true;
                pnlFeedback.Visible = false;
                hdnAssignmentID.Value = assignmentID.ToString();
                lblAssignmentTitle.Text = assignment?.Title ?? "";
            }
            else if (e.CommandName == "ViewFeedback")
            {
                int userID = (int)Session["CurrentUserID"];
                AssignmentBLL bll = new AssignmentBLL();
                Submission sub = bll.GetStudentSubmission(userID, assignmentID);
                if (sub != null)
                {
                    pnlFeedback.Visible = true;
                    pnlUpload.Visible = false;
                    lblSubmittedDate.Text = sub.SubmittedDate.ToString("MMM dd, yyyy hh:mm tt");
                    lblMarks.Text = sub.Marks.HasValue ? sub.Marks.Value.ToString("F1") + " / 100" : "Not graded yet";
                    lblFeedback.Text = string.IsNullOrEmpty(sub.Feedback) ? "No feedback yet." : sub.Feedback;
                }
            }
        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (!fuSubmission.HasFile)
            {
                ShowMessage("Please select a file to upload.", false);
                return;
            }

            try
            {
                int assignmentID = int.Parse(hdnAssignmentID.Value);
                int userID = (int)Session["CurrentUserID"];

                string filePath = FileHelper.SaveFile(fuSubmission.PostedFile, "Submissions");

                AssignmentBLL bll = new AssignmentBLL();
                bll.Submit(new Submission
                {
                    AssignmentID = assignmentID,
                    StudentID = userID,
                    FilePath = filePath
                });

                ShowMessage("Assignment submitted successfully!", true);
                pnlUpload.Visible = false;
                LoadAssignments();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            pnlUpload.Visible = false;
        }

        private void ShowMessage(string msg, bool success)
        {
            lblMessage.Text = "<div class='alert " + (success ? "alert-success" : "alert-danger") + " mt-3'>" + msg + "</div>";
            lblMessage.Visible = true;
        }
    }
}
