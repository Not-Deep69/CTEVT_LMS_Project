-- =============================================
-- CTEVT Learning Management System
-- Database: CTEVT_LMS_DB
--
-- Script:  CreateDatabase.sql
-- Purpose: Creates the complete database schema
--          with all tables, constraints, indexes,
--          and sample seed data.
--
-- Target:  Microsoft SQL Server 2016+ / SSMS 2022
-- Run:     Open in SSMS -> New Query -> Execute (F5)
--
-- Tables Created: 14
-- Foreign Keys:   16
-- Indexes:        16
--
-- Default Seed Credentials:
--   Admin     : admin@ctevt.edu.np           / Admin@123
--   Tutor  1  : rajesh.sharma@ctevt.edu.np   / Tutor@123
--   Tutor  2  : sita.thapa@ctevt.edu.np      / Tutor@123
--   Student 1 : aarav.poudel@student.ctevt.edu.np  / Student@123
--   Student 2 : priya.gurung@student.ctevt.edu.np  / Student@123
--
-- Password Hash Algorithm:
--   SHA2_256( VARCHAR(password + salt) )
--   Stored as lowercase hex string.
--   C# equivalent: SHA256 over UTF-8 bytes of (password + salt),
--   output as lowercase hex via BitConverter.
-- =============================================

-- =============================================
-- STEP 1: Create Database
-- =============================================
USE master;
GO

IF DB_ID('CTEVT_LMS_DB') IS NULL
BEGIN
    CREATE DATABASE CTEVT_LMS_DB;
    PRINT '>> Database CTEVT_LMS_DB created successfully.';
END
ELSE
BEGIN
    PRINT '>> Database CTEVT_LMS_DB already exists. Skipping creation.';
END
GO

USE CTEVT_LMS_DB;
GO

PRINT '>> Using database CTEVT_LMS_DB.';
GO

-- =============================================
-- STEP 2: Create Tables
-- Ordered by dependency (parent tables first)
-- =============================================

-- -------------------------------------------------
-- Table 1: Roles
-- Stores role definitions (Admin, Tutor, Student)
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Roles' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Roles
    (
        RoleID      INT IDENTITY(1,1)   NOT NULL,
        RoleName    NVARCHAR(50)        NOT NULL,

        CONSTRAINT PK_Roles PRIMARY KEY CLUSTERED (RoleID)
    );
    PRINT '>> Table [Roles] created.';
END
GO

-- -------------------------------------------------
-- Table 2: Categories
-- Course category classifications
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Categories' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Categories
    (
        CategoryID      INT IDENTITY(1,1)   NOT NULL,
        CategoryName    NVARCHAR(100)       NOT NULL,

        CONSTRAINT PK_Categories PRIMARY KEY CLUSTERED (CategoryID)
    );
    PRINT '>> Table [Categories] created.';
END
GO

-- -------------------------------------------------
-- Table 3: Users
-- All system users (admin, tutors, students)
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Users' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Users
    (
        UserID          INT IDENTITY(1,1)   NOT NULL,
        RoleID          INT                 NOT NULL,
        Name            NVARCHAR(100)       NOT NULL,
        Email           NVARCHAR(256)       NOT NULL,
        PasswordHash    NVARCHAR(256)       NOT NULL,
        PasswordSalt    NVARCHAR(256)       NOT NULL,
        Status          BIT                 NOT NULL    DEFAULT 1,

        CONSTRAINT PK_Users PRIMARY KEY CLUSTERED (UserID),
        CONSTRAINT UQ_Users_Email UNIQUE NONCLUSTERED (Email)
    );
    PRINT '>> Table [Users] created.';
END
GO

-- -------------------------------------------------
-- Table 4: Courses
-- Course catalog with tutor and category links
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Courses' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Courses
    (
        CourseID     INT IDENTITY(1,1)   NOT NULL,
        Title        NVARCHAR(200)       NOT NULL,
        Description  NVARCHAR(MAX)       NULL,
        TutorID      INT                 NOT NULL,
        CategoryID   INT                 NOT NULL,
        Status       NVARCHAR(20)        NOT NULL    DEFAULT N'Active',

        CONSTRAINT PK_Courses PRIMARY KEY CLUSTERED (CourseID),
        CONSTRAINT CK_Courses_Status CHECK (Status IN (N'Active', N'Inactive', N'Draft'))
    );
    PRINT '>> Table [Courses] created.';
END
GO

-- -------------------------------------------------
-- Table 5: Lessons
-- Learning content within courses
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Lessons' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Lessons
    (
        LessonID    INT IDENTITY(1,1)   NOT NULL,
        CourseID     INT                 NOT NULL,
        Title        NVARCHAR(200)       NOT NULL,
        Content      NVARCHAR(MAX)       NULL,
        VideoURL     NVARCHAR(500)       NULL,

        CONSTRAINT PK_Lessons PRIMARY KEY CLUSTERED (LessonID)
    );
    PRINT '>> Table [Lessons] created.';
END
GO

-- -------------------------------------------------
-- Table 6: Resources
-- Downloadable files attached to lessons
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Resources' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Resources
    (
        ResourceID  INT IDENTITY(1,1)   NOT NULL,
        LessonID    INT                 NOT NULL,
        FileName    NVARCHAR(256)       NOT NULL,
        FilePath    NVARCHAR(500)       NOT NULL,

        CONSTRAINT PK_Resources PRIMARY KEY CLUSTERED (ResourceID)
    );
    PRINT '>> Table [Resources] created.';
END
GO

-- -------------------------------------------------
-- Table 7: Enrollments
-- Student-course enrollment records
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Enrollments' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Enrollments
    (
        EnrollmentID    INT IDENTITY(1,1)   NOT NULL,
        UserID          INT                 NOT NULL,
        CourseID        INT                 NOT NULL,
        EnrolledDate    DATETIME            NOT NULL    DEFAULT GETDATE(),

        CONSTRAINT PK_Enrollments PRIMARY KEY CLUSTERED (EnrollmentID),
        CONSTRAINT UQ_Enrollments_User_Course UNIQUE (UserID, CourseID)
    );
    PRINT '>> Table [Enrollments] created.';
END
GO

-- -------------------------------------------------
-- Table 8: Assignments
-- Course assignments with deadlines
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Assignments' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Assignments
    (
        AssignmentID    INT IDENTITY(1,1)   NOT NULL,
        CourseID         INT                 NOT NULL,
        Title            NVARCHAR(200)       NOT NULL,
        Description      NVARCHAR(MAX)       NULL,
        Deadline         DATETIME            NOT NULL,

        CONSTRAINT PK_Assignments PRIMARY KEY CLUSTERED (AssignmentID)
    );
    PRINT '>> Table [Assignments] created.';
END
GO

-- -------------------------------------------------
-- Table 9: Submissions
-- Student assignment submissions with grading
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Submissions' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Submissions
    (
        SubmissionID    INT IDENTITY(1,1)   NOT NULL,
        AssignmentID    INT                 NOT NULL,
        StudentID       INT                 NOT NULL,
        FilePath        NVARCHAR(500)       NOT NULL,
        Marks           DECIMAL(5,2)        NULL,
        Feedback        NVARCHAR(MAX)       NULL,
        SubmittedDate   DATETIME            NOT NULL    DEFAULT GETDATE(),

        CONSTRAINT PK_Submissions PRIMARY KEY CLUSTERED (SubmissionID),
        CONSTRAINT CK_Submissions_Marks CHECK (Marks IS NULL OR (Marks >= 0 AND Marks <= 100))
    );
    PRINT '>> Table [Submissions] created.';
END
GO

-- -------------------------------------------------
-- Table 10: Quizzes
-- Course quizzes
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Quizzes' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Quizzes
    (
        QuizID      INT IDENTITY(1,1)   NOT NULL,
        CourseID     INT                 NOT NULL,
        Title        NVARCHAR(200)       NOT NULL,

        CONSTRAINT PK_Quizzes PRIMARY KEY CLUSTERED (QuizID)
    );
    PRINT '>> Table [Quizzes] created.';
END
GO

-- -------------------------------------------------
-- Table 11: Questions
-- Quiz questions
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Questions' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Questions
    (
        QuestionID      INT IDENTITY(1,1)   NOT NULL,
        QuizID          INT                 NOT NULL,
        QuestionText    NVARCHAR(MAX)       NOT NULL,

        CONSTRAINT PK_Questions PRIMARY KEY CLUSTERED (QuestionID)
    );
    PRINT '>> Table [Questions] created.';
END
GO

-- -------------------------------------------------
-- Table 12: QuestionOptions
-- Multiple-choice options for quiz questions
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'QuestionOptions' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.QuestionOptions
    (
        OptionID    INT IDENTITY(1,1)   NOT NULL,
        QuestionID  INT                 NOT NULL,
        OptionText  NVARCHAR(500)       NOT NULL,
        IsCorrect   BIT                 NOT NULL    DEFAULT 0,

        CONSTRAINT PK_QuestionOptions PRIMARY KEY CLUSTERED (OptionID)
    );
    PRINT '>> Table [QuestionOptions] created.';
END
GO

-- -------------------------------------------------
-- Table 13: QuizAttempts
-- Records of student quiz attempts and scores
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'QuizAttempts' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.QuizAttempts
    (
        AttemptID   INT IDENTITY(1,1)   NOT NULL,
        UserID      INT                 NOT NULL,
        QuizID      INT                 NOT NULL,
        Score       DECIMAL(5,2)        NOT NULL,
        AttemptDate DATETIME            NOT NULL    DEFAULT GETDATE(),

        CONSTRAINT PK_QuizAttempts PRIMARY KEY CLUSTERED (AttemptID),
        CONSTRAINT CK_QuizAttempts_Score CHECK (Score >= 0 AND Score <= 100)
    );
    PRINT '>> Table [QuizAttempts] created.';
END
GO

-- -------------------------------------------------
-- Table 14: Announcements
-- System and course announcements
-- -------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Announcements' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
    CREATE TABLE dbo.Announcements
    (
        AnnouncementID  INT IDENTITY(1,1)   NOT NULL,
        UserID          INT                 NOT NULL,
        Title           NVARCHAR(200)       NOT NULL,
        Message         NVARCHAR(MAX)       NOT NULL,
        DateCreated     DATETIME            NOT NULL    DEFAULT GETDATE(),

        CONSTRAINT PK_Announcements PRIMARY KEY CLUSTERED (AnnouncementID)
    );
    PRINT '>> Table [Announcements] created.';
END
GO

PRINT '>> All 14 tables created successfully.';
GO

-- =============================================
-- STEP 3: Foreign Key Constraints
-- Using ALTER TABLE as per project requirements
-- Naming convention: FK_ChildTable_ParentTable
-- =============================================

-- FK 1: Users.RoleID -> Roles.RoleID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Users_Roles')
BEGIN
    ALTER TABLE dbo.Users
    ADD CONSTRAINT FK_Users_Roles
    FOREIGN KEY (RoleID) REFERENCES dbo.Roles(RoleID);
    PRINT '>> FK: Users.RoleID -> Roles.RoleID';
END
GO

-- FK 2: Courses.TutorID -> Users.UserID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Courses_Users')
BEGIN
    ALTER TABLE dbo.Courses
    ADD CONSTRAINT FK_Courses_Users
    FOREIGN KEY (TutorID) REFERENCES dbo.Users(UserID);
    PRINT '>> FK: Courses.TutorID -> Users.UserID';
END
GO

-- FK 3: Courses.CategoryID -> Categories.CategoryID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Courses_Categories')
BEGIN
    ALTER TABLE dbo.Courses
    ADD CONSTRAINT FK_Courses_Categories
    FOREIGN KEY (CategoryID) REFERENCES dbo.Categories(CategoryID);
    PRINT '>> FK: Courses.CategoryID -> Categories.CategoryID';
END
GO

-- FK 4: Lessons.CourseID -> Courses.CourseID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Lessons_Courses')
BEGIN
    ALTER TABLE dbo.Lessons
    ADD CONSTRAINT FK_Lessons_Courses
    FOREIGN KEY (CourseID) REFERENCES dbo.Courses(CourseID);
    PRINT '>> FK: Lessons.CourseID -> Courses.CourseID';
END
GO

-- FK 5: Resources.LessonID -> Lessons.LessonID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Resources_Lessons')
BEGIN
    ALTER TABLE dbo.Resources
    ADD CONSTRAINT FK_Resources_Lessons
    FOREIGN KEY (LessonID) REFERENCES dbo.Lessons(LessonID);
    PRINT '>> FK: Resources.LessonID -> Lessons.LessonID';
END
GO

-- FK 6: Enrollments.UserID -> Users.UserID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Enrollments_Users')
BEGIN
    ALTER TABLE dbo.Enrollments
    ADD CONSTRAINT FK_Enrollments_Users
    FOREIGN KEY (UserID) REFERENCES dbo.Users(UserID);
    PRINT '>> FK: Enrollments.UserID -> Users.UserID';
END
GO

-- FK 7: Enrollments.CourseID -> Courses.CourseID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Enrollments_Courses')
BEGIN
    ALTER TABLE dbo.Enrollments
    ADD CONSTRAINT FK_Enrollments_Courses
    FOREIGN KEY (CourseID) REFERENCES dbo.Courses(CourseID);
    PRINT '>> FK: Enrollments.CourseID -> Courses.CourseID';
END
GO

-- FK 8: Assignments.CourseID -> Courses.CourseID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Assignments_Courses')
BEGIN
    ALTER TABLE dbo.Assignments
    ADD CONSTRAINT FK_Assignments_Courses
    FOREIGN KEY (CourseID) REFERENCES dbo.Courses(CourseID);
    PRINT '>> FK: Assignments.CourseID -> Courses.CourseID';
END
GO

-- FK 9: Submissions.AssignmentID -> Assignments.AssignmentID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Submissions_Assignments')
BEGIN
    ALTER TABLE dbo.Submissions
    ADD CONSTRAINT FK_Submissions_Assignments
    FOREIGN KEY (AssignmentID) REFERENCES dbo.Assignments(AssignmentID);
    PRINT '>> FK: Submissions.AssignmentID -> Assignments.AssignmentID';
END
GO

-- FK 10: Submissions.StudentID -> Users.UserID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Submissions_Users')
BEGIN
    ALTER TABLE dbo.Submissions
    ADD CONSTRAINT FK_Submissions_Users
    FOREIGN KEY (StudentID) REFERENCES dbo.Users(UserID);
    PRINT '>> FK: Submissions.StudentID -> Users.UserID';
END
GO

-- FK 11: Quizzes.CourseID -> Courses.CourseID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Quizzes_Courses')
BEGIN
    ALTER TABLE dbo.Quizzes
    ADD CONSTRAINT FK_Quizzes_Courses
    FOREIGN KEY (CourseID) REFERENCES dbo.Courses(CourseID);
    PRINT '>> FK: Quizzes.CourseID -> Courses.CourseID';
END
GO

-- FK 12: Questions.QuizID -> Quizzes.QuizID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Questions_Quizzes')
BEGIN
    ALTER TABLE dbo.Questions
    ADD CONSTRAINT FK_Questions_Quizzes
    FOREIGN KEY (QuizID) REFERENCES dbo.Quizzes(QuizID);
    PRINT '>> FK: Questions.QuizID -> Quizzes.QuizID';
END
GO

-- FK 13: QuestionOptions.QuestionID -> Questions.QuestionID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_QuestionOptions_Questions')
BEGIN
    ALTER TABLE dbo.QuestionOptions
    ADD CONSTRAINT FK_QuestionOptions_Questions
    FOREIGN KEY (QuestionID) REFERENCES dbo.Questions(QuestionID);
    PRINT '>> FK: QuestionOptions.QuestionID -> Questions.QuestionID';
END
GO

-- FK 14: QuizAttempts.UserID -> Users.UserID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_QuizAttempts_Users')
BEGIN
    ALTER TABLE dbo.QuizAttempts
    ADD CONSTRAINT FK_QuizAttempts_Users
    FOREIGN KEY (UserID) REFERENCES dbo.Users(UserID);
    PRINT '>> FK: QuizAttempts.UserID -> Users.UserID';
END
GO

-- FK 15: QuizAttempts.QuizID -> Quizzes.QuizID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_QuizAttempts_Quizzes')
BEGIN
    ALTER TABLE dbo.QuizAttempts
    ADD CONSTRAINT FK_QuizAttempts_Quizzes
    FOREIGN KEY (QuizID) REFERENCES dbo.Quizzes(QuizID);
    PRINT '>> FK: QuizAttempts.QuizID -> Quizzes.QuizID';
END
GO

-- FK 16: Announcements.UserID -> Users.UserID
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Announcements_Users')
BEGIN
    ALTER TABLE dbo.Announcements
    ADD CONSTRAINT FK_Announcements_Users
    FOREIGN KEY (UserID) REFERENCES dbo.Users(UserID);
    PRINT '>> FK: Announcements.UserID -> Users.UserID';
END
GO

PRINT '>> All 16 foreign key constraints created successfully.';
GO

-- =============================================
-- STEP 4: Non-Clustered Indexes
-- On foreign key columns for query performance
-- =============================================

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Users_RoleID' AND object_id = OBJECT_ID('dbo.Users'))
    CREATE NONCLUSTERED INDEX IX_Users_RoleID ON dbo.Users(RoleID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Courses_TutorID' AND object_id = OBJECT_ID('dbo.Courses'))
    CREATE NONCLUSTERED INDEX IX_Courses_TutorID ON dbo.Courses(TutorID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Courses_CategoryID' AND object_id = OBJECT_ID('dbo.Courses'))
    CREATE NONCLUSTERED INDEX IX_Courses_CategoryID ON dbo.Courses(CategoryID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Courses_Status' AND object_id = OBJECT_ID('dbo.Courses'))
    CREATE NONCLUSTERED INDEX IX_Courses_Status ON dbo.Courses(Status);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Lessons_CourseID' AND object_id = OBJECT_ID('dbo.Lessons'))
    CREATE NONCLUSTERED INDEX IX_Lessons_CourseID ON dbo.Lessons(CourseID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Resources_LessonID' AND object_id = OBJECT_ID('dbo.Resources'))
    CREATE NONCLUSTERED INDEX IX_Resources_LessonID ON dbo.Resources(LessonID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Enrollments_UserID' AND object_id = OBJECT_ID('dbo.Enrollments'))
    CREATE NONCLUSTERED INDEX IX_Enrollments_UserID ON dbo.Enrollments(UserID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Enrollments_CourseID' AND object_id = OBJECT_ID('dbo.Enrollments'))
    CREATE NONCLUSTERED INDEX IX_Enrollments_CourseID ON dbo.Enrollments(CourseID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Assignments_CourseID' AND object_id = OBJECT_ID('dbo.Assignments'))
    CREATE NONCLUSTERED INDEX IX_Assignments_CourseID ON dbo.Assignments(CourseID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Submissions_AssignmentID' AND object_id = OBJECT_ID('dbo.Submissions'))
    CREATE NONCLUSTERED INDEX IX_Submissions_AssignmentID ON dbo.Submissions(AssignmentID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Submissions_StudentID' AND object_id = OBJECT_ID('dbo.Submissions'))
    CREATE NONCLUSTERED INDEX IX_Submissions_StudentID ON dbo.Submissions(StudentID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Quizzes_CourseID' AND object_id = OBJECT_ID('dbo.Quizzes'))
    CREATE NONCLUSTERED INDEX IX_Quizzes_CourseID ON dbo.Quizzes(CourseID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Questions_QuizID' AND object_id = OBJECT_ID('dbo.Questions'))
    CREATE NONCLUSTERED INDEX IX_Questions_QuizID ON dbo.Questions(QuizID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_QuestionOptions_QuestionID' AND object_id = OBJECT_ID('dbo.QuestionOptions'))
    CREATE NONCLUSTERED INDEX IX_QuestionOptions_QuestionID ON dbo.QuestionOptions(QuestionID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_QuizAttempts_UserID' AND object_id = OBJECT_ID('dbo.QuizAttempts'))
    CREATE NONCLUSTERED INDEX IX_QuizAttempts_UserID ON dbo.QuizAttempts(UserID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_QuizAttempts_QuizID' AND object_id = OBJECT_ID('dbo.QuizAttempts'))
    CREATE NONCLUSTERED INDEX IX_QuizAttempts_QuizID ON dbo.QuizAttempts(QuizID);
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Announcements_UserID' AND object_id = OBJECT_ID('dbo.Announcements'))
    CREATE NONCLUSTERED INDEX IX_Announcements_UserID ON dbo.Announcements(UserID);
GO

PRINT '>> All indexes created successfully.';
GO

-- =============================================
-- STEP 5: Seed Data
-- Inserts sample data for testing.
-- Only runs if the Roles table is empty
-- (indicating a fresh database).
-- =============================================

IF NOT EXISTS (SELECT 1 FROM dbo.Roles)
BEGIN

    PRINT '>> Inserting seed data...';

    -- -------------------------------------------------
    -- Roles
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.Roles ON;
    INSERT INTO dbo.Roles (RoleID, RoleName) VALUES
        (1, N'Admin'),
        (2, N'Tutor'),
        (3, N'Student');
    SET IDENTITY_INSERT dbo.Roles OFF;
    PRINT '   - Roles inserted (3 rows).';

    -- -------------------------------------------------
    -- Categories
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.Categories ON;
    INSERT INTO dbo.Categories (CategoryID, CategoryName) VALUES
        (1, N'Programming'),
        (2, N'Web Development'),
        (3, N'Database Management'),
        (4, N'Networking'),
        (5, N'Cybersecurity'),
        (6, N'Data Science');
    SET IDENTITY_INSERT dbo.Categories OFF;
    PRINT '   - Categories inserted (6 rows).';

    -- -------------------------------------------------
    -- Users (with hashed passwords)
    -- Algorithm: SHA2_256 over VARCHAR bytes of (password + salt)
    -- C# must use: Encoding.UTF8.GetBytes(password + salt)
    --              then SHA256, output lowercase hex.
    -- -------------------------------------------------
    DECLARE @Salt1 VARCHAR(256) = 'x7K9mP2qR4sT6uV8wY1zA3bC5dE7fG9';
    DECLARE @Salt2 VARCHAR(256) = 'aB3cD5eF7gH9iJ1kL3mN5oP7qR9sT1u';
    DECLARE @Salt3 VARCHAR(256) = 'pQ8rS0tU2vW4xY6zA8bC0dE2fG4hI6jK';
    DECLARE @Salt4 VARCHAR(256) = 'mN7oP9qR1sT3uV5wX7yZ9aB1cD3eF5gH';
    DECLARE @Salt5 VARCHAR(256) = 'jK6lM8nO0pQ2rS4tU6vW8xY0zA2bC4dE';

    DECLARE @Hash1 VARCHAR(128) = LOWER(CONVERT(VARCHAR(128), HASHBYTES('SHA2_256', CAST(('Admin@123'   + @Salt1) AS VARCHAR(MAX))), 2));
    DECLARE @Hash2 VARCHAR(128) = LOWER(CONVERT(VARCHAR(128), HASHBYTES('SHA2_256', CAST(('Tutor@123'   + @Salt2) AS VARCHAR(MAX))), 2));
    DECLARE @Hash3 VARCHAR(128) = LOWER(CONVERT(VARCHAR(128), HASHBYTES('SHA2_256', CAST(('Tutor@123'   + @Salt3) AS VARCHAR(MAX))), 2));
    DECLARE @Hash4 VARCHAR(128) = LOWER(CONVERT(VARCHAR(128), HASHBYTES('SHA2_256', CAST(('Student@123' + @Salt4) AS VARCHAR(MAX))), 2));
    DECLARE @Hash5 VARCHAR(128) = LOWER(CONVERT(VARCHAR(128), HASHBYTES('SHA2_256', CAST(('Student@123' + @Salt5) AS VARCHAR(MAX))), 2));

    SET IDENTITY_INSERT dbo.Users ON;
    INSERT INTO dbo.Users (UserID, RoleID, Name, Email, PasswordHash, PasswordSalt, Status) VALUES
        (1, 1, N'System Administrator',  N'admin@ctevt.edu.np',                    @Hash1, @Salt1, 1),
        (2, 2, N'Rajesh Sharma',         N'rajesh.sharma@ctevt.edu.np',             @Hash2, @Salt2, 1),
        (3, 2, N'Sita Thapa',            N'sita.thapa@ctevt.edu.np',               @Hash3, @Salt3, 1),
        (4, 3, N'Aarav Poudel',          N'aarav.poudel@student.ctevt.edu.np',      @Hash4, @Salt4, 1),
        (5, 3, N'Priya Gurung',          N'priya.gurung@student.ctevt.edu.np',      @Hash5, @Salt5, 1);
    SET IDENTITY_INSERT dbo.Users OFF;
    PRINT '   - Users inserted (5 rows).';

    -- -------------------------------------------------
    -- Courses (5 courses across 5 categories)
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.Courses ON;
    INSERT INTO dbo.Courses (CourseID, Title, Description, TutorID, CategoryID, Status) VALUES
        (1,
         N'Introduction to C Programming',
         N'Learn the fundamentals of C programming language including variables, control structures, functions, arrays, and pointers. This course builds a strong foundation for software development.',
         2, 1, N'Active'),
        (2,
         N'Web Development with HTML CSS and JavaScript',
         N'Master the core technologies of the web. Build responsive websites using HTML5 for structure, CSS3 for styling, and JavaScript for interactivity and dynamic behavior.',
         2, 2, N'Active'),
        (3,
         N'Database Design and SQL Server',
         N'Understand relational database concepts, normalization, and SQL Server. Learn to write queries, create stored procedures, and design efficient database schemas.',
         3, 3, N'Active'),
        (4,
         N'Computer Networking Fundamentals',
         N'Explore the essential concepts of computer networking including the OSI model, TCP/IP, IP addressing, subnetting, routing, and network security basics.',
         3, 4, N'Active'),
        (5,
         N'Introduction to Cybersecurity',
         N'Discover the world of information security. Learn about common threats, attack vectors, defensive strategies, cryptography basics, and security best practices.',
         2, 5, N'Active');
    SET IDENTITY_INSERT dbo.Courses OFF;
    PRINT '   - Courses inserted (5 rows).';

    -- -------------------------------------------------
    -- Lessons (3 per course = 15 lessons)
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.Lessons ON;
    INSERT INTO dbo.Lessons (LessonID, CourseID, Title, Content, VideoURL) VALUES
        -- Course 1: C Programming
        (1, 1,
         N'Introduction to Programming Concepts',
         N'Programming is the process of creating instructions that tell a computer how to perform a task. This lesson introduces fundamental concepts including algorithms, flowcharts, and pseudocode. Understanding these basics is essential before learning any programming language. We explore how programmers think about problem-solving and translate human logic into machine-readable instructions.',
         N'https://www.youtube.com/embed/zOjov-2OZ0E'),
        (2, 1,
         N'Variables Data Types and Operators',
         N'Variables are named containers for storing data values. In C, every variable must be declared with a specific data type before use. This lesson covers integer (int), floating-point (float, double), character (char), and void types. We also explore arithmetic, relational, logical, and assignment operators that manipulate these values.',
         N'https://www.youtube.com/embed/aIQk1O08zpg'),
        (3, 1,
         N'Control Structures and Loops',
         N'Control structures determine the flow of program execution. This lesson covers decision-making with if-else statements and switch-case, as well as repetition using for, while, and do-while loops. Mastering control flow is critical for writing programs that respond to different conditions and process data efficiently.',
         NULL),

        -- Course 2: Web Development
        (4, 2,
         N'HTML5 Fundamentals and Document Structure',
         N'HTML5 is the standard markup language for creating web pages. This lesson covers the document structure including DOCTYPE, head, body, semantic elements (header, nav, main, footer, article, section), and proper use of headings, paragraphs, links, images, lists, and tables.',
         N'https://www.youtube.com/embed/UB1O30fR-EE'),
        (5, 2,
         N'CSS3 Styling and Layouts',
         N'CSS3 controls the visual presentation of web pages. This lesson covers selectors, the box model, colors, typography, backgrounds, and modern layout techniques including Flexbox and CSS Grid. We also explore responsive design principles and media queries for mobile-friendly websites.',
         N'https://www.youtube.com/embed/yfoY53QXEnI'),
        (6, 2,
         N'JavaScript Basics and DOM Manipulation',
         N'JavaScript adds interactivity to web pages. This lesson covers variables, data types, functions, events, and the Document Object Model (DOM). Learn how to select elements, modify content, handle user events, and create dynamic web experiences without page reloads.',
         NULL),

        -- Course 3: Database Design
        (7, 3,
         N'Introduction to Relational Databases',
         N'Relational databases store data in structured tables with rows and columns. This lesson introduces key concepts including tables, records, fields, primary keys, foreign keys, and the relationships between entities. We examine how relational databases maintain data integrity through constraints.',
         N'https://www.youtube.com/embed/wR0jg0eQsZA'),
        (8, 3,
         N'SQL Queries and Statements',
         N'SQL (Structured Query Language) is the standard language for managing relational databases. This lesson covers the four main operations: SELECT for retrieval, INSERT for adding data, UPDATE for modifications, and DELETE for removal. We practice writing queries with WHERE clauses, JOINs, GROUP BY, and ORDER BY.',
         NULL),
        (9, 3,
         N'Database Normalization and Design',
         N'Normalization is the process of organizing database tables to reduce redundancy and improve data integrity. This lesson covers First Normal Form (1NF), Second Normal Form (2NF), and Third Normal Form (3NF). We practice designing efficient schemas using Entity-Relationship diagrams.',
         NULL),

        -- Course 4: Networking
        (10, 4,
         N'Introduction to Computer Networks',
         N'A computer network connects devices to share resources and communicate. This lesson covers network types (LAN, WAN, MAN), topologies (star, bus, ring, mesh), and transmission media. We explore how data travels across networks and the role of networking hardware like switches, routers, and hubs.',
         N'https://www.youtube.com/embed/3QhU9jd03a0'),
        (11, 4,
         N'OSI Model and TCP IP Protocol Suite',
         N'The OSI model divides network communication into seven layers: Physical, Data Link, Network, Transport, Session, Presentation, and Application. This lesson explores each layer and maps it to the practical four-layer TCP/IP model. Understanding these models is fundamental to troubleshooting network issues.',
         NULL),
        (12, 4,
         N'IP Addressing and Subnetting',
         N'IP addresses uniquely identify devices on a network. This lesson covers IPv4 addressing, address classes (A, B, C), subnet masks, and the subnetting process. We practice calculating network addresses, broadcast addresses, and valid host ranges for given subnets.',
         NULL),

        -- Course 5: Cybersecurity
        (13, 5,
         N'Introduction to Information Security',
         N'Information security protects data from unauthorized access, modification, and destruction. This lesson introduces the CIA triad (Confidentiality, Integrity, Availability), security policies, risk management, and the importance of security awareness in organizations.',
         N'https://www.youtube.com/embed/inWWhr5tnEA'),
        (14, 5,
         N'Common Cyber Threats and Attacks',
         N'Understanding threats is the first step to defense. This lesson covers malware types (viruses, worms, trojans, ransomware), social engineering attacks (phishing, pretexting), network attacks (DDoS, Man-in-the-Middle, SQL injection), and how attackers exploit vulnerabilities.',
         NULL),
        (15, 5,
         N'Network Security Fundamentals',
         N'Securing a network requires multiple layers of defense. This lesson covers firewalls, intrusion detection systems (IDS), virtual private networks (VPN), encryption protocols (SSL/TLS), and best practices for securing wired and wireless networks.',
         NULL);
    SET IDENTITY_INSERT dbo.Lessons OFF;
    PRINT '   - Lessons inserted (15 rows).';

    -- -------------------------------------------------
    -- Resources (sample downloadable files)
    -- Note: Physical files must be placed in ~/Uploads/Resources/
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.Resources ON;
    INSERT INTO dbo.Resources (ResourceID, LessonID, FileName, FilePath) VALUES
        (1, 1, N'C_Programming_Introduction_Notes.pdf',    N'~/Uploads/Resources/c_programming_intro_001.pdf'),
        (2, 2, N'C_Data_Types_CheatSheet.pdf',             N'~/Uploads/Resources/c_datatypes_cheatsheet_002.pdf'),
        (3, 4, N'HTML5_Quick_Reference.pdf',               N'~/Uploads/Resources/html5_quick_ref_003.pdf'),
        (4, 5, N'CSS3_Flexbox_Guide.pdf',                  N'~/Uploads/Resources/css3_flexbox_guide_004.pdf'),
        (5, 7, N'SQL_Commands_Reference.pdf',              N'~/Uploads/Resources/sql_commands_ref_005.pdf'),
        (6, 10, N'Networking_Basics_Slides.pptx',          N'~/Uploads/Resources/networking_basics_006.pptx'),
        (7, 13, N'Cybersecurity_Fundamentals_Slides.pptx', N'~/Uploads/Resources/cybersec_fundamentals_007.pptx');
    SET IDENTITY_INSERT dbo.Resources OFF;
    PRINT '   - Resources inserted (7 rows).';

    -- -------------------------------------------------
    -- Enrollments (students enrolled in courses)
    -- Student Aarav (4): Courses 1, 2, 3
    -- Student Priya (5): Courses 2, 4, 5
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.Enrollments ON;
    INSERT INTO dbo.Enrollments (EnrollmentID, UserID, CourseID, EnrolledDate) VALUES
        (1, 4, 1, '2026-08-01'),
        (2, 4, 2, '2026-08-05'),
        (3, 4, 3, '2026-08-10'),
        (4, 5, 2, '2026-08-03'),
        (5, 5, 4, '2026-08-07'),
        (6, 5, 5, '2026-08-12');
    SET IDENTITY_INSERT dbo.Enrollments OFF;
    PRINT '   - Enrollments inserted (6 rows).';

    -- -------------------------------------------------
    -- Assignments (1 per course = 5 assignments)
    -- Deadlines set in the future for testing
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.Assignments ON;
    INSERT INTO dbo.Assignments (AssignmentID, CourseID, Title, Description, Deadline) VALUES
        (1, 1,
         N'Build a Calculator in C',
         N'Write a C program that implements a simple calculator supporting addition, subtraction, multiplication, and division. Use functions for each operation and handle division by zero errors. Submit the .c source file.',
         '2027-01-15 23:59:00'),
        (2, 2,
         N'Personal Portfolio Website',
         N'Create a responsive personal portfolio website using HTML5, CSS3, and JavaScript. Include sections for About, Skills, Projects, and Contact. Ensure the site works on both desktop and mobile devices.',
         '2027-01-20 23:59:00'),
        (3, 3,
         N'Library Database Schema Design',
         N'Design a normalized relational database schema for a library management system. Include ER diagrams, table definitions, sample SQL CREATE statements, and at least 5 sample queries. Submit as a PDF document.',
         '2027-01-25 23:59:00'),
        (4, 4,
         N'Network Topology Design Project',
         N'Design a network topology for a small office with 50 workstations, 3 servers, and wireless access. Include an IP addressing scheme with subnetting, a network diagram, and a list of required hardware.',
         '2027-02-01 23:59:00'),
        (5, 5,
         N'Security Vulnerability Assessment Report',
         N'Conduct a simulated vulnerability assessment of a sample web application. Document at least 5 potential vulnerabilities, explain their impact, and propose mitigation strategies. Submit as a PDF report.',
         '2027-02-05 23:59:00');
    SET IDENTITY_INSERT dbo.Assignments OFF;
    PRINT '   - Assignments inserted (5 rows).';

    -- -------------------------------------------------
    -- Submissions (sample graded and ungraded)
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.Submissions ON;
    INSERT INTO dbo.Submissions (SubmissionID, AssignmentID, StudentID, FilePath, Marks, Feedback, SubmittedDate) VALUES
        (1, 1, 4,
         N'~/Uploads/Submissions/aarav_calculator_001.c',
         85.00,
         N'Good implementation. Functions are well-structured. Consider adding input validation for non-numeric entries.',
         '2026-12-20 14:30:00'),
        (2, 2, 4,
         N'~/Uploads/Submissions/aarav_portfolio_002.zip',
         NULL, NULL,
         '2026-12-28 09:15:00'),
        (3, 2, 5,
         N'~/Uploads/Submissions/priya_portfolio_003.zip',
         92.50,
         N'Excellent responsive design! Very creative use of CSS animations. The contact form could use JavaScript validation.',
         '2026-12-22 16:45:00');
    SET IDENTITY_INSERT dbo.Submissions OFF;
    PRINT '   - Submissions inserted (3 rows).';

    -- -------------------------------------------------
    -- Quizzes (1 per course = 5 quizzes)
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.Quizzes ON;
    INSERT INTO dbo.Quizzes (QuizID, CourseID, Title) VALUES
        (1, 1, N'C Programming Basics Quiz'),
        (2, 2, N'Web Development Fundamentals Quiz'),
        (3, 3, N'SQL and Database Concepts Quiz'),
        (4, 4, N'Networking Concepts Quiz'),
        (5, 5, N'Cybersecurity Awareness Quiz');
    SET IDENTITY_INSERT dbo.Quizzes OFF;
    PRINT '   - Quizzes inserted (5 rows).';

    -- -------------------------------------------------
    -- Questions (3 per quiz = 15 questions)
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.Questions ON;
    INSERT INTO dbo.Questions (QuestionID, QuizID, QuestionText) VALUES
        -- Quiz 1: C Programming
        (1,  1, N'What is the correct syntax for the main function in C?'),
        (2,  1, N'Which data type is used to store decimal numbers in C?'),
        (3,  1, N'What does the printf() function do in C?'),

        -- Quiz 2: Web Development
        (4,  2, N'What does HTML stand for?'),
        (5,  2, N'Which CSS property is used to change the text color?'),
        (6,  2, N'How do you declare a variable in JavaScript using modern syntax?'),

        -- Quiz 3: Database
        (7,  3, N'What does SQL stand for?'),
        (8,  3, N'Which SQL command is used to retrieve data from a table?'),
        (9,  3, N'What is the purpose of a primary key in a database table?'),

        -- Quiz 4: Networking
        (10, 4, N'How many layers are in the OSI model?'),
        (11, 4, N'What does TCP stand for?'),
        (12, 4, N'Which network device operates at Layer 3 of the OSI model?'),

        -- Quiz 5: Cybersecurity
        (13, 5, N'What does CIA stand for in information security?'),
        (14, 5, N'What type of attack floods a server with requests to make it unavailable?'),
        (15, 5, N'What is phishing?');
    SET IDENTITY_INSERT dbo.Questions OFF;
    PRINT '   - Questions inserted (15 rows).';

    -- -------------------------------------------------
    -- QuestionOptions (4 per question = 60 options)
    -- IsCorrect = 1 marks the correct answer
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.QuestionOptions ON;
    INSERT INTO dbo.QuestionOptions (OptionID, QuestionID, OptionText, IsCorrect) VALUES
        -- Q1: main function syntax
        (1,  1, N'int main() { }',          1),
        (2,  1, N'void main[] { }',         0),
        (3,  1, N'function main() { }',     0),
        (4,  1, N'def main():',             0),

        -- Q2: Decimal data type
        (5,  2, N'int',                     0),
        (6,  2, N'char',                    0),
        (7,  2, N'float',                   1),
        (8,  2, N'boolean',                 0),

        -- Q3: printf()
        (9,  3, N'Reads input from keyboard',         0),
        (10, 3, N'Prints output to the console',      1),
        (11, 3, N'Declares a variable',                0),
        (12, 3, N'Creates a loop',                     0),

        -- Q4: HTML stands for
        (13, 4, N'Hyper Text Markup Language',         1),
        (14, 4, N'High Technical Modern Language',     0),
        (15, 4, N'Hyper Transfer Markup Language',     0),
        (16, 4, N'Home Tool Markup Language',          0),

        -- Q5: CSS text color
        (17, 5, N'font-color',              0),
        (18, 5, N'text-color',              0),
        (19, 5, N'color',                   1),
        (20, 5, N'text-style',              0),

        -- Q6: JS variable declaration
        (21, 6, N'variable x = 5',          0),
        (22, 6, N'let x = 5',              1),
        (23, 6, N'dim x = 5',              0),
        (24, 6, N'var: x = 5',             0),

        -- Q7: SQL stands for
        (25, 7, N'Simple Query Language',           0),
        (26, 7, N'Structured Query Language',       1),
        (27, 7, N'Standard Question Language',      0),
        (28, 7, N'System Query Language',           0),

        -- Q8: SQL retrieve command
        (29, 8, N'GET',                     0),
        (30, 8, N'FETCH',                   0),
        (31, 8, N'SELECT',                  1),
        (32, 8, N'RETRIEVE',               0),

        -- Q9: Primary key purpose
        (33, 9, N'To store encrypted data',                            0),
        (34, 9, N'To create a backup of the table',                    0),
        (35, 9, N'To uniquely identify each record in a table',        1),
        (36, 9, N'To connect two different databases',                 0),

        -- Q10: OSI layers count
        (37, 10, N'5',                      0),
        (38, 10, N'6',                      0),
        (39, 10, N'7',                      1),
        (40, 10, N'8',                      0),

        -- Q11: TCP stands for
        (41, 11, N'Transfer Control Protocol',          0),
        (42, 11, N'Transmission Control Protocol',      1),
        (43, 11, N'Technical Control Process',          0),
        (44, 11, N'Total Communication Protocol',       0),

        -- Q12: Layer 3 device
        (45, 12, N'Hub',                    0),
        (46, 12, N'Switch',                 0),
        (47, 12, N'Router',                 1),
        (48, 12, N'Repeater',              0),

        -- Q13: CIA in security
        (49, 13, N'Confidentiality, Integrity, Availability',    1),
        (50, 13, N'Control, Information, Access',                0),
        (51, 13, N'Computer, Internet, Authority',               0),
        (52, 13, N'Cyber, Intelligence, Agency',                 0),

        -- Q14: Flooding attack
        (53, 14, N'Phishing',                           0),
        (54, 14, N'Man-in-the-Middle',                  0),
        (55, 14, N'Denial of Service (DoS)',            1),
        (56, 14, N'SQL Injection',                      0),

        -- Q15: Phishing definition
        (57, 15, N'A type of computer virus',                                                                   0),
        (58, 15, N'A fraudulent attempt to obtain sensitive information by disguising as a trustworthy entity',  1),
        (59, 15, N'A method of encrypting data for secure transmission',                                        0),
        (60, 15, N'A type of firewall configuration technique',                                                 0);
    SET IDENTITY_INSERT dbo.QuestionOptions OFF;
    PRINT '   - QuestionOptions inserted (60 rows).';

    -- -------------------------------------------------
    -- QuizAttempts (sample student quiz scores)
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.QuizAttempts ON;
    INSERT INTO dbo.QuizAttempts (AttemptID, UserID, QuizID, Score, AttemptDate) VALUES
        (1, 4, 1, 66.67, '2026-09-15 10:30:00'),
        (2, 4, 2, 100.00, '2026-09-18 14:00:00'),
        (3, 5, 2, 66.67, '2026-09-16 11:00:00'),
        (4, 5, 4, 100.00, '2026-09-20 09:30:00');
    SET IDENTITY_INSERT dbo.QuizAttempts OFF;
    PRINT '   - QuizAttempts inserted (4 rows).';

    -- -------------------------------------------------
    -- Announcements
    -- -------------------------------------------------
    SET IDENTITY_INSERT dbo.Announcements ON;
    INSERT INTO dbo.Announcements (AnnouncementID, UserID, Title, Message, DateCreated) VALUES
        (1, 1,
         N'Welcome to CTEVT LMS',
         N'Welcome to the CTEVT Learning Management System! We are excited to launch this digital learning platform for all students and tutors. Please explore the available courses, enroll in subjects of your interest, and begin your learning journey. For any technical issues, please contact the system administrator.',
         '2026-08-01 09:00:00'),
        (2, 2,
         N'New Course Available: C Programming',
         N'A new course on Introduction to C Programming is now available. This course covers the fundamentals of C language including variables, control structures, functions, and pointers. Enroll today and start building your programming skills!',
         '2026-08-05 10:30:00'),
        (3, 3,
         N'Assignment Deadline Extended',
         N'The deadline for the Library Database Schema Design assignment in the Database Design and SQL Server course has been extended by one week. Please use this extra time to refine your ER diagrams and SQL scripts. Submit before the new deadline.',
         '2026-09-01 14:00:00'),
        (4, 2,
         N'Web Development Tips and Resources',
         N'Check out the newly uploaded resources for the Web Development course. New CSS Flexbox and JavaScript DOM reference guides have been added to the lessons. These cheat sheets will help you with your portfolio project assignment.',
         '2026-09-10 11:15:00');
    SET IDENTITY_INSERT dbo.Announcements OFF;
    PRINT '   - Announcements inserted (4 rows).';

    PRINT '>> All seed data inserted successfully.';

END
ELSE
BEGIN
    PRINT '>> Seed data already exists. Skipping insertion.';
END
GO

-- =============================================
-- VERIFICATION QUERIES
-- Run these to confirm everything was created:
-- =============================================
PRINT '';
PRINT '=============================================';
PRINT 'DATABASE CREATION COMPLETE - VERIFICATION';
PRINT '=============================================';

-- Count tables
SELECT 'Total Tables' AS [Check], COUNT(*) AS [Count]
FROM sys.tables WHERE schema_id = SCHEMA_ID('dbo');

-- Count foreign keys
SELECT 'Total Foreign Keys' AS [Check], COUNT(*) AS [Count]
FROM sys.foreign_keys;

-- Count indexes (non-clustered only)
SELECT 'Total NC Indexes' AS [Check], COUNT(*) AS [Count]
FROM sys.indexes
WHERE type = 2 AND object_id IN (SELECT object_id FROM sys.tables WHERE schema_id = SCHEMA_ID('dbo'));

-- Row counts per table
SELECT
    t.name AS [Table],
    p.rows AS [Row Count]
FROM sys.tables t
INNER JOIN sys.partitions p ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
  AND t.schema_id = SCHEMA_ID('dbo')
ORDER BY t.name;
GO

PRINT '';
PRINT '>> Script execution complete.';
PRINT '>> Database CTEVT_LMS_DB is ready for use.';
GO
