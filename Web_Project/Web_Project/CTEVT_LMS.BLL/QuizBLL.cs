using System;
using System.Collections.Generic;
using CTEVT_LMS.DAL;
using CTEVT_LMS.Models;

namespace CTEVT_LMS.BLL
{
    public class QuizBLL
    {
        private readonly QuizDAL _quizDAL = new QuizDAL();
        private readonly QuestionDAL _questionDAL = new QuestionDAL();
        private readonly QuestionOptionDAL _optionDAL = new QuestionOptionDAL();
        private readonly QuizAttemptDAL _attemptDAL = new QuizAttemptDAL();

        // Quiz CRUD
        public int CreateQuiz(Quiz quiz) => _quizDAL.Insert(quiz);
        public Quiz GetByID(int quizID) => _quizDAL.GetByID(quizID);
        public List<Quiz> GetByCourse(int courseID) => _quizDAL.GetByCourse(courseID);
        public List<Quiz> GetByStudentCourses(int studentID) => _quizDAL.GetByStudentCourses(studentID);

        public bool DeleteQuiz(int quizID)
        {
            // Delete options, then questions, then quiz (cascade manually)
            List<Question> questions = _questionDAL.GetByQuiz(quizID);
            foreach (Question q in questions)
                _optionDAL.DeleteByQuestion(q.QuestionID);
            _questionDAL.DeleteByQuiz(quizID);
            return _quizDAL.Delete(quizID) > 0;
        }

        // Questions
        public int AddQuestion(Question question) => _questionDAL.Insert(question);
        public List<Question> GetQuestions(int quizID) => _questionDAL.GetByQuiz(quizID);
        public List<Question> GetQuestionsWithOptions(int quizID) => _questionDAL.GetByQuizWithOptions(quizID);

        // Options
        public int AddOption(QuestionOption option) => _optionDAL.Insert(option);
        public List<QuestionOption> GetOptions(int questionID) => _optionDAL.GetByQuestion(questionID);

        // Quiz Attempts
        public bool HasAttempted(int userID, int quizID) => _attemptDAL.HasAttempted(userID, quizID);
        public QuizAttempt GetAttempt(int userID, int quizID) => _attemptDAL.GetByUserAndQuiz(userID, quizID);
        public List<QuizAttempt> GetAttemptsByUser(int userID) => _attemptDAL.GetByUser(userID);
        public List<QuizAttempt> GetAttemptsByQuiz(int quizID) => _attemptDAL.GetByQuiz(quizID);

        /// <summary>
        /// Calculates quiz score based on selected answers and records the attempt.
        /// </summary>
        /// <param name="userID">Student ID</param>
        /// <param name="quizID">Quiz ID</param>
        /// <param name="selectedOptionIDs">Dictionary of QuestionID -> selected OptionID</param>
        /// <returns>Score as a percentage (0-100)</returns>
        public decimal TakeQuiz(int userID, int quizID, Dictionary<int, int> selectedOptionIDs)
        {
            if (_attemptDAL.HasAttempted(userID, quizID))
                throw new InvalidOperationException("You have already attempted this quiz.");

            List<Question> questions = _questionDAL.GetByQuizWithOptions(quizID);
            if (questions.Count == 0)
                throw new InvalidOperationException("This quiz has no questions.");

            int correctCount = 0;
            foreach (Question question in questions)
            {
                if (selectedOptionIDs.ContainsKey(question.QuestionID))
                {
                    int selectedOptionID = selectedOptionIDs[question.QuestionID];
                    foreach (QuestionOption option in question.Options)
                    {
                        if (option.OptionID == selectedOptionID && option.IsCorrect)
                        {
                            correctCount++;
                            break;
                        }
                    }
                }
            }

            decimal score = Math.Round((decimal)correctCount / questions.Count * 100, 2);

            // Record the attempt
            _attemptDAL.Insert(new QuizAttempt
            {
                UserID = userID,
                QuizID = quizID,
                Score = score
            });

            return score;
        }
    }
}
