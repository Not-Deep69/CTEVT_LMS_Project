using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.DAL
{
    public class SubmissionDAL
    {
        public int Insert(Submission submission)
        {
            string query = @"INSERT INTO Submissions (AssignmentID, StudentID, FilePath, SubmittedDate)
                             VALUES (@AssignmentID, @StudentID, @FilePath, GETDATE());
                             SELECT SCOPE_IDENTITY();";
            return Convert.ToInt32(DBHelper.ExecuteScalar(query,
                new SqlParameter("@AssignmentID", submission.AssignmentID),
                new SqlParameter("@StudentID", submission.StudentID),
                new SqlParameter("@FilePath", (object)submission.FilePath ?? DBNull.Value)));
        }

        public List<Submission> GetByAssignment(int assignmentID)
        {
            string query = @"SELECT s.SubmissionID, s.AssignmentID, s.StudentID, s.FilePath, s.Marks, s.Feedback, s.SubmittedDate,
                                    u.Name AS StudentName, a.Title AS AssignmentTitle
                             FROM Submissions s
                             INNER JOIN Users u ON s.StudentID = u.UserID
                             INNER JOIN Assignments a ON s.AssignmentID = a.AssignmentID
                             WHERE s.AssignmentID = @AssignmentID
                             ORDER BY s.SubmittedDate DESC";
            return MapSubmissions(DBHelper.ExecuteQuery(query, new SqlParameter("@AssignmentID", assignmentID)));
        }

        public List<Submission> GetByStudent(int studentID)
        {
            string query = @"SELECT s.SubmissionID, s.AssignmentID, s.StudentID, s.FilePath, s.Marks, s.Feedback, s.SubmittedDate,
                                    u.Name AS StudentName, a.Title AS AssignmentTitle
                             FROM Submissions s
                             INNER JOIN Users u ON s.StudentID = u.UserID
                             INNER JOIN Assignments a ON s.AssignmentID = a.AssignmentID
                             WHERE s.StudentID = @StudentID
                             ORDER BY s.SubmittedDate DESC";
            return MapSubmissions(DBHelper.ExecuteQuery(query, new SqlParameter("@StudentID", studentID)));
        }

        public Submission GetByStudentAndAssignment(int studentID, int assignmentID)
        {
            string query = @"SELECT s.SubmissionID, s.AssignmentID, s.StudentID, s.FilePath, s.Marks, s.Feedback, s.SubmittedDate,
                                    u.Name AS StudentName, a.Title AS AssignmentTitle
                             FROM Submissions s
                             INNER JOIN Users u ON s.StudentID = u.UserID
                             INNER JOIN Assignments a ON s.AssignmentID = a.AssignmentID
                             WHERE s.StudentID = @StudentID AND s.AssignmentID = @AssignmentID";
            DataTable dt = DBHelper.ExecuteQuery(query,
                new SqlParameter("@StudentID", studentID),
                new SqlParameter("@AssignmentID", assignmentID));
            if (dt.Rows.Count == 0) return null;
            return MapSubmission(dt.Rows[0]);
        }

        public int UpdateGrade(int submissionID, decimal marks, string feedback)
        {
            string query = @"UPDATE Submissions SET Marks = @Marks, Feedback = @Feedback
                             WHERE SubmissionID = @ID";
            return DBHelper.ExecuteNonQuery(query,
                new SqlParameter("@Marks", marks),
                new SqlParameter("@Feedback", (object)feedback ?? DBNull.Value),
                new SqlParameter("@ID", submissionID));
        }

        private List<Submission> MapSubmissions(DataTable dt)
        {
            List<Submission> list = new List<Submission>();
            foreach (DataRow row in dt.Rows) list.Add(MapSubmission(row));
            return list;
        }

        private Submission MapSubmission(DataRow row)
        {
            return new Submission
            {
                SubmissionID = (int)row["SubmissionID"],
                AssignmentID = (int)row["AssignmentID"],
                StudentID = (int)row["StudentID"],
                FilePath = row["FilePath"] == DBNull.Value ? null : row["FilePath"].ToString(),
                Marks = row["Marks"] == DBNull.Value ? (decimal?)null : Convert.ToDecimal(row["Marks"]),
                Feedback = row["Feedback"] == DBNull.Value ? null : row["Feedback"].ToString(),
                SubmittedDate = (DateTime)row["SubmittedDate"],
                StudentName = row["StudentName"].ToString(),
                AssignmentTitle = row["AssignmentTitle"].ToString()
            };
        }
    }
}
