using System;
using System.Collections.Generic;
using CTEVT_LMS.DAL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.BLL
{
    public class AssignmentBLL
    {
        private readonly AssignmentDAL _assignmentDAL = new AssignmentDAL();
        private readonly SubmissionDAL _submissionDAL = new SubmissionDAL();

        // Assignment CRUD
        public int Create(Assignment assignment) => _assignmentDAL.Insert(assignment);
        public Assignment GetByID(int id) => _assignmentDAL.GetByID(id);
        public List<Assignment> GetByCourse(int courseID) => _assignmentDAL.GetByCourse(courseID);
        public List<Assignment> GetByStudentCourses(int studentID) => _assignmentDAL.GetByStudentCourses(studentID);
        public bool Update(Assignment assignment) => _assignmentDAL.Update(assignment) > 0;
        public bool Delete(int id) => _assignmentDAL.Delete(id) > 0;

        // Submissions
        public int Submit(Submission submission)
        {
            // Check if already submitted
            Submission existing = _submissionDAL.GetByStudentAndAssignment(submission.StudentID, submission.AssignmentID);
            if (existing != null)
                throw new InvalidOperationException("You have already submitted this assignment.");

            // Check deadline
            Assignment assignment = _assignmentDAL.GetByID(submission.AssignmentID);
            if (assignment != null && DateTime.Now > assignment.Deadline)
                throw new InvalidOperationException("The deadline for this assignment has passed.");

            return _submissionDAL.Insert(submission);
        }

        public List<Submission> GetSubmissionsByAssignment(int assignmentID) => _submissionDAL.GetByAssignment(assignmentID);
        public List<Submission> GetSubmissionsByStudent(int studentID) => _submissionDAL.GetByStudent(studentID);
        public Submission GetStudentSubmission(int studentID, int assignmentID) => _submissionDAL.GetByStudentAndAssignment(studentID, assignmentID);

        public bool Grade(int submissionID, decimal marks, string feedback)
        {
            if (marks < 0 || marks > 100)
                throw new ArgumentException("Marks must be between 0 and 100.");

            return _submissionDAL.UpdateGrade(submissionID, marks, feedback) > 0;
        }
    }
}
