-- =============================================
-- CTEVT Learning Management System
-- Database: CTEVT_LMS_DB
--
-- Script:  ResetDatabase.sql
-- Purpose: Drops and completely recreates the
--          database from scratch with fresh
--          seed data.
--
-- WARNING: This script DESTROYS all existing data!
--
-- Target:  Microsoft SQL Server 2016+ / SSMS 2022
-- Run:     Open in SSMS -> New Query -> Execute (F5)
-- =============================================

USE master;
GO

-- =============================================
-- STEP 1: Drop Existing Database
-- Forces all connections closed before dropping.
-- =============================================
IF DB_ID('CTEVT_LMS_DB') IS NOT NULL
BEGIN
    PRINT '>> Closing all connections to CTEVT_LMS_DB...';
    ALTER DATABASE CTEVT_LMS_DB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE CTEVT_LMS_DB;
    PRINT '>> Database CTEVT_LMS_DB dropped successfully.';
END
ELSE
BEGIN
    PRINT '>> Database CTEVT_LMS_DB does not exist. Creating fresh.';
END
GO

-- =============================================
-- STEP 2: Create Fresh Database
-- =============================================
CREATE DATABASE CTEVT_LMS_DB;
PRINT '>> Database CTEVT_LMS_DB created.';
GO

USE CTEVT_LMS_DB;
GO

-- =============================================
-- STEP 3: Create All Tables (fresh, no IF checks)
-- =============================================

CREATE TABLE dbo.Roles
(
    RoleID      INT IDENTITY(1,1)   NOT NULL,
    RoleName    NVARCHAR(50)        NOT NULL,
    CONSTRAINT PK_Roles PRIMARY KEY CLUSTERED (RoleID)
);

CREATE TABLE dbo.Categories
(
    CategoryID      INT IDENTITY(1,1)   NOT NULL,
    CategoryName    NVARCHAR(100)       NOT NULL,
    CONSTRAINT PK_Categories PRIMARY KEY CLUSTERED (CategoryID)
);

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

CREATE TABLE dbo.Lessons
(
    LessonID    INT IDENTITY(1,1)   NOT NULL,
    CourseID     INT                 NOT NULL,
    Title        NVARCHAR(200)       NOT NULL,
    Content      NVARCHAR(MAX)       NULL,
    VideoURL     NVARCHAR(500)       NULL,
    CONSTRAINT PK_Lessons PRIMARY KEY CLUSTERED (LessonID)
);

CREATE TABLE dbo.Resources
(
    ResourceID  INT IDENTITY(1,1)   NOT NULL,
    LessonID    INT                 NOT NULL,
    FileName    NVARCHAR(256)       NOT NULL,
    FilePath    NVARCHAR(500)       NOT NULL,
    CONSTRAINT PK_Resources PRIMARY KEY CLUSTERED (ResourceID)
);

CREATE TABLE dbo.Enrollments
(
    EnrollmentID    INT IDENTITY(1,1)   NOT NULL,
    UserID          INT                 NOT NULL,
    CourseID        INT                 NOT NULL,
    EnrolledDate    DATETIME            NOT NULL    DEFAULT GETDATE(),
    CONSTRAINT PK_Enrollments PRIMARY KEY CLUSTERED (EnrollmentID),
    CONSTRAINT UQ_Enrollments_User_Course UNIQUE (UserID, CourseID)
);

CREATE TABLE dbo.Assignments
(
    AssignmentID    INT IDENTITY(1,1)   NOT NULL,
    CourseID         INT                 NOT NULL,
    Title            NVARCHAR(200)       NOT NULL,
    Description      NVARCHAR(MAX)       NULL,
    Deadline         DATETIME            NOT NULL,
    CONSTRAINT PK_Assignments PRIMARY KEY CLUSTERED (AssignmentID)
);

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

CREATE TABLE dbo.Quizzes
(
    QuizID      INT IDENTITY(1,1)   NOT NULL,
    CourseID     INT                 NOT NULL,
    Title        NVARCHAR(200)       NOT NULL,
    CONSTRAINT PK_Quizzes PRIMARY KEY CLUSTERED (QuizID)
);

CREATE TABLE dbo.Questions
(
    QuestionID      INT IDENTITY(1,1)   NOT NULL,
    QuizID          INT                 NOT NULL,
    QuestionText    NVARCHAR(MAX)       NOT NULL,
    CONSTRAINT PK_Questions PRIMARY KEY CLUSTERED (QuestionID)
);

CREATE TABLE dbo.QuestionOptions
(
    OptionID    INT IDENTITY(1,1)   NOT NULL,
    QuestionID  INT                 NOT NULL,
    OptionText  NVARCHAR(500)       NOT NULL,
    IsCorrect   BIT                 NOT NULL    DEFAULT 0,
    CONSTRAINT PK_QuestionOptions PRIMARY KEY CLUSTERED (OptionID)
);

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

CREATE TABLE dbo.Announcements
(
    AnnouncementID  INT IDENTITY(1,1)   NOT NULL,
    UserID          INT                 NOT NULL,
    Title           NVARCHAR(200)       NOT NULL,
    Message         NVARCHAR(MAX)       NOT NULL,
    DateCreated     DATETIME            NOT NULL    DEFAULT GETDATE(),
    CONSTRAINT PK_Announcements PRIMARY KEY CLUSTERED (AnnouncementID)
);
GO

PRINT '>> All 14 tables created.';
GO

-- =============================================
-- STEP 4: Foreign Key Constraints
-- =============================================

ALTER TABLE dbo.Users
    ADD CONSTRAINT FK_Users_Roles
    FOREIGN KEY (RoleID) REFERENCES dbo.Roles(RoleID);

ALTER TABLE dbo.Courses
    ADD CONSTRAINT FK_Courses_Users
    FOREIGN KEY (TutorID) REFERENCES dbo.Users(UserID);

ALTER TABLE dbo.Courses
    ADD CONSTRAINT FK_Courses_Categories
    FOREIGN KEY (CategoryID) REFERENCES dbo.Categories(CategoryID);

ALTER TABLE dbo.Lessons
    ADD CONSTRAINT FK_Lessons_Courses
    FOREIGN KEY (CourseID) REFERENCES dbo.Courses(CourseID);

ALTER TABLE dbo.Resources
    ADD CONSTRAINT FK_Resources_Lessons
    FOREIGN KEY (LessonID) REFERENCES dbo.Lessons(LessonID);

ALTER TABLE dbo.Enrollments
    ADD CONSTRAINT FK_Enrollments_Users
    FOREIGN KEY (UserID) REFERENCES dbo.Users(UserID);

ALTER TABLE dbo.Enrollments
    ADD CONSTRAINT FK_Enrollments_Courses
    FOREIGN KEY (CourseID) REFERENCES dbo.Courses(CourseID);

ALTER TABLE dbo.Assignments
    ADD CONSTRAINT FK_Assignments_Courses
    FOREIGN KEY (CourseID) REFERENCES dbo.Courses(CourseID);

ALTER TABLE dbo.Submissions
    ADD CONSTRAINT FK_Submissions_Assignments
    FOREIGN KEY (AssignmentID) REFERENCES dbo.Assignments(AssignmentID);

ALTER TABLE dbo.Submissions
    ADD CONSTRAINT FK_Submissions_Users
    FOREIGN KEY (StudentID) REFERENCES dbo.Users(UserID);

ALTER TABLE dbo.Quizzes
    ADD CONSTRAINT FK_Quizzes_Courses
    FOREIGN KEY (CourseID) REFERENCES dbo.Courses(CourseID);

ALTER TABLE dbo.Questions
    ADD CONSTRAINT FK_Questions_Quizzes
    FOREIGN KEY (QuizID) REFERENCES dbo.Quizzes(QuizID);

ALTER TABLE dbo.QuestionOptions
    ADD CONSTRAINT FK_QuestionOptions_Questions
    FOREIGN KEY (QuestionID) REFERENCES dbo.Questions(QuestionID);

ALTER TABLE dbo.QuizAttempts
    ADD CONSTRAINT FK_QuizAttempts_Users
    FOREIGN KEY (UserID) REFERENCES dbo.Users(UserID);

ALTER TABLE dbo.QuizAttempts
    ADD CONSTRAINT FK_QuizAttempts_Quizzes
    FOREIGN KEY (QuizID) REFERENCES dbo.Quizzes(QuizID);

ALTER TABLE dbo.Announcements
    ADD CONSTRAINT FK_Announcements_Users
    FOREIGN KEY (UserID) REFERENCES dbo.Users(UserID);
GO

PRINT '>> All 16 foreign key constraints created.';
GO

-- =============================================
-- STEP 5: Non-Clustered Indexes
-- =============================================

CREATE NONCLUSTERED INDEX IX_Users_RoleID              ON dbo.Users(RoleID);
CREATE NONCLUSTERED INDEX IX_Courses_TutorID           ON dbo.Courses(TutorID);
CREATE NONCLUSTERED INDEX IX_Courses_CategoryID        ON dbo.Courses(CategoryID);
CREATE NONCLUSTERED INDEX IX_Courses_Status            ON dbo.Courses(Status);
CREATE NONCLUSTERED INDEX IX_Lessons_CourseID           ON dbo.Lessons(CourseID);
CREATE NONCLUSTERED INDEX IX_Resources_LessonID        ON dbo.Resources(LessonID);
CREATE NONCLUSTERED INDEX IX_Enrollments_UserID        ON dbo.Enrollments(UserID);
CREATE NONCLUSTERED INDEX IX_Enrollments_CourseID      ON dbo.Enrollments(CourseID);
CREATE NONCLUSTERED INDEX IX_Assignments_CourseID      ON dbo.Assignments(CourseID);
CREATE NONCLUSTERED INDEX IX_Submissions_AssignmentID  ON dbo.Submissions(AssignmentID);
CREATE NONCLUSTERED INDEX IX_Submissions_StudentID     ON dbo.Submissions(StudentID);
CREATE NONCLUSTERED INDEX IX_Quizzes_CourseID          ON dbo.Quizzes(CourseID);
CREATE NONCLUSTERED INDEX IX_Questions_QuizID          ON dbo.Questions(QuizID);
CREATE NONCLUSTERED INDEX IX_QuestionOptions_QuestionID ON dbo.QuestionOptions(QuestionID);
CREATE NONCLUSTERED INDEX IX_QuizAttempts_UserID       ON dbo.QuizAttempts(UserID);
CREATE NONCLUSTERED INDEX IX_QuizAttempts_QuizID       ON dbo.QuizAttempts(QuizID);
CREATE NONCLUSTERED INDEX IX_Announcements_UserID      ON dbo.Announcements(UserID);
GO

PRINT '>> All indexes created.';
GO

-- =============================================
-- STEP 6: Seed Data
-- =============================================

-- Roles
SET IDENTITY_INSERT dbo.Roles ON;
INSERT INTO dbo.Roles (RoleID, RoleName) VALUES
    (1, N'Admin'), (2, N'Tutor'), (3, N'Student');
SET IDENTITY_INSERT dbo.Roles OFF;

-- Categories
SET IDENTITY_INSERT dbo.Categories ON;
INSERT INTO dbo.Categories (CategoryID, CategoryName) VALUES
    (1, N'Programming'), (2, N'Web Development'), (3, N'Database Management'),
    (4, N'Networking'), (5, N'Cybersecurity'), (6, N'Data Science');
SET IDENTITY_INSERT dbo.Categories OFF;

-- Users with hashed passwords
DECLARE @S1 VARCHAR(256) = 'x7K9mP2qR4sT6uV8wY1zA3bC5dE7fG9';
DECLARE @S2 VARCHAR(256) = 'aB3cD5eF7gH9iJ1kL3mN5oP7qR9sT1u';
DECLARE @S3 VARCHAR(256) = 'pQ8rS0tU2vW4xY6zA8bC0dE2fG4hI6jK';
DECLARE @S4 VARCHAR(256) = 'mN7oP9qR1sT3uV5wX7yZ9aB1cD3eF5gH';
DECLARE @S5 VARCHAR(256) = 'jK6lM8nO0pQ2rS4tU6vW8xY0zA2bC4dE';

DECLARE @H1 VARCHAR(128) = LOWER(CONVERT(VARCHAR(128), HASHBYTES('SHA2_256', CAST(('Admin@123'   + @S1) AS VARCHAR(MAX))), 2));
DECLARE @H2 VARCHAR(128) = LOWER(CONVERT(VARCHAR(128), HASHBYTES('SHA2_256', CAST(('Tutor@123'   + @S2) AS VARCHAR(MAX))), 2));
DECLARE @H3 VARCHAR(128) = LOWER(CONVERT(VARCHAR(128), HASHBYTES('SHA2_256', CAST(('Tutor@123'   + @S3) AS VARCHAR(MAX))), 2));
DECLARE @H4 VARCHAR(128) = LOWER(CONVERT(VARCHAR(128), HASHBYTES('SHA2_256', CAST(('Student@123' + @S4) AS VARCHAR(MAX))), 2));
DECLARE @H5 VARCHAR(128) = LOWER(CONVERT(VARCHAR(128), HASHBYTES('SHA2_256', CAST(('Student@123' + @S5) AS VARCHAR(MAX))), 2));

SET IDENTITY_INSERT dbo.Users ON;
INSERT INTO dbo.Users (UserID, RoleID, Name, Email, PasswordHash, PasswordSalt, Status) VALUES
    (1, 1, N'System Administrator',  N'admin@ctevt.edu.np',                  @H1, @S1, 1),
    (2, 2, N'Rajesh Sharma',         N'rajesh.sharma@ctevt.edu.np',           @H2, @S2, 1),
    (3, 2, N'Sita Thapa',            N'sita.thapa@ctevt.edu.np',             @H3, @S3, 1),
    (4, 3, N'Aarav Poudel',          N'aarav.poudel@student.ctevt.edu.np',    @H4, @S4, 1),
    (5, 3, N'Priya Gurung',          N'priya.gurung@student.ctevt.edu.np',    @H5, @S5, 1);
SET IDENTITY_INSERT dbo.Users OFF;

-- Courses
SET IDENTITY_INSERT dbo.Courses ON;
INSERT INTO dbo.Courses (CourseID, Title, Description, TutorID, CategoryID, Status) VALUES
    (1, N'Introduction to C Programming',
     N'Learn the fundamentals of C programming language including variables, control structures, functions, arrays, and pointers.',
     2, 1, N'Active'),
    (2, N'Web Development with HTML CSS and JavaScript',
     N'Master the core technologies of the web. Build responsive websites using HTML5, CSS3, and JavaScript.',
     2, 2, N'Active'),
    (3, N'Database Design and SQL Server',
     N'Understand relational database concepts, normalization, and SQL Server. Learn to write queries and design schemas.',
     3, 3, N'Active'),
    (4, N'Computer Networking Fundamentals',
     N'Explore the essential concepts of computer networking including the OSI model, TCP/IP, IP addressing, and subnetting.',
     3, 4, N'Active'),
    (5, N'Introduction to Cybersecurity',
     N'Discover the world of information security. Learn about common threats, defensive strategies, and security best practices.',
     2, 5, N'Active');
SET IDENTITY_INSERT dbo.Courses OFF;

-- Lessons (3 per course)
SET IDENTITY_INSERT dbo.Lessons ON;
INSERT INTO dbo.Lessons (LessonID, CourseID, Title, Content, VideoURL) VALUES
    (1,  1, N'Introduction to Programming Concepts',
     N'Programming is the process of creating instructions that tell a computer how to perform a task. This lesson introduces algorithms, flowcharts, and pseudocode.',
     N'https://www.youtube.com/embed/zOjov-2OZ0E'),
    (2,  1, N'Variables Data Types and Operators',
     N'Variables are named containers for storing data values. This lesson covers int, float, char, double types and arithmetic, relational, logical operators.',
     N'https://www.youtube.com/embed/aIQk1O08zpg'),
    (3,  1, N'Control Structures and Loops',
     N'Control structures determine program flow. Covers if-else, switch-case, and for/while/do-while loops.',
     NULL),
    (4,  2, N'HTML5 Fundamentals and Document Structure',
     N'HTML5 is the standard markup language for creating web pages. Covers semantic elements, headings, links, images, lists, and tables.',
     N'https://www.youtube.com/embed/UB1O30fR-EE'),
    (5,  2, N'CSS3 Styling and Layouts',
     N'CSS3 controls visual presentation. Covers selectors, box model, Flexbox, Grid, and responsive design with media queries.',
     N'https://www.youtube.com/embed/yfoY53QXEnI'),
    (6,  2, N'JavaScript Basics and DOM Manipulation',
     N'JavaScript adds interactivity. Covers variables, functions, events, and DOM manipulation for dynamic web experiences.',
     NULL),
    (7,  3, N'Introduction to Relational Databases',
     N'Relational databases store data in structured tables. Introduces primary keys, foreign keys, and entity relationships.',
     N'https://www.youtube.com/embed/wR0jg0eQsZA'),
    (8,  3, N'SQL Queries and Statements',
     N'SQL is the standard language for databases. Covers SELECT, INSERT, UPDATE, DELETE, JOINs, GROUP BY, and ORDER BY.',
     NULL),
    (9,  3, N'Database Normalization and Design',
     N'Normalization reduces redundancy and improves integrity. Covers 1NF, 2NF, 3NF and ER diagram design.',
     NULL),
    (10, 4, N'Introduction to Computer Networks',
     N'Computer networks connect devices to share resources. Covers LAN, WAN, MAN, topologies, and transmission media.',
     N'https://www.youtube.com/embed/3QhU9jd03a0'),
    (11, 4, N'OSI Model and TCP IP Protocol Suite',
     N'The OSI model has seven layers. This lesson explores each layer and maps it to the four-layer TCP/IP model.',
     NULL),
    (12, 4, N'IP Addressing and Subnetting',
     N'IP addresses uniquely identify devices. Covers IPv4 classes, subnet masks, and subnetting calculations.',
     NULL),
    (13, 5, N'Introduction to Information Security',
     N'Information security protects data. Introduces the CIA triad, security policies, and risk management.',
     N'https://www.youtube.com/embed/inWWhr5tnEA'),
    (14, 5, N'Common Cyber Threats and Attacks',
     N'Covers malware types, social engineering, phishing, DDoS, Man-in-the-Middle, and SQL injection attacks.',
     NULL),
    (15, 5, N'Network Security Fundamentals',
     N'Covers firewalls, IDS, VPN, SSL/TLS encryption, and best practices for network security.',
     NULL);
SET IDENTITY_INSERT dbo.Lessons OFF;

-- Resources
SET IDENTITY_INSERT dbo.Resources ON;
INSERT INTO dbo.Resources (ResourceID, LessonID, FileName, FilePath) VALUES
    (1, 1,  N'C_Programming_Introduction_Notes.pdf',    N'~/Uploads/Resources/c_programming_intro_001.pdf'),
    (2, 2,  N'C_Data_Types_CheatSheet.pdf',             N'~/Uploads/Resources/c_datatypes_cheatsheet_002.pdf'),
    (3, 4,  N'HTML5_Quick_Reference.pdf',               N'~/Uploads/Resources/html5_quick_ref_003.pdf'),
    (4, 5,  N'CSS3_Flexbox_Guide.pdf',                  N'~/Uploads/Resources/css3_flexbox_guide_004.pdf'),
    (5, 7,  N'SQL_Commands_Reference.pdf',              N'~/Uploads/Resources/sql_commands_ref_005.pdf'),
    (6, 10, N'Networking_Basics_Slides.pptx',           N'~/Uploads/Resources/networking_basics_006.pptx'),
    (7, 13, N'Cybersecurity_Fundamentals_Slides.pptx',  N'~/Uploads/Resources/cybersec_fundamentals_007.pptx');
SET IDENTITY_INSERT dbo.Resources OFF;

-- Enrollments
SET IDENTITY_INSERT dbo.Enrollments ON;
INSERT INTO dbo.Enrollments (EnrollmentID, UserID, CourseID, EnrolledDate) VALUES
    (1, 4, 1, '2026-08-01'), (2, 4, 2, '2026-08-05'), (3, 4, 3, '2026-08-10'),
    (4, 5, 2, '2026-08-03'), (5, 5, 4, '2026-08-07'), (6, 5, 5, '2026-08-12');
SET IDENTITY_INSERT dbo.Enrollments OFF;

-- Assignments
SET IDENTITY_INSERT dbo.Assignments ON;
INSERT INTO dbo.Assignments (AssignmentID, CourseID, Title, Description, Deadline) VALUES
    (1, 1, N'Build a Calculator in C',
     N'Write a C program implementing a simple calculator. Use functions for each operation and handle division by zero.',
     '2027-01-15 23:59:00'),
    (2, 2, N'Personal Portfolio Website',
     N'Create a responsive portfolio using HTML5, CSS3, and JavaScript with About, Skills, Projects, and Contact sections.',
     '2027-01-20 23:59:00'),
    (3, 3, N'Library Database Schema Design',
     N'Design a normalized schema for a library system. Include ER diagrams, CREATE statements, and sample queries.',
     '2027-01-25 23:59:00'),
    (4, 4, N'Network Topology Design Project',
     N'Design a network for a small office with 50 workstations. Include IP addressing scheme and network diagram.',
     '2027-02-01 23:59:00'),
    (5, 5, N'Security Vulnerability Assessment Report',
     N'Document at least 5 potential vulnerabilities, explain impact, and propose mitigation strategies.',
     '2027-02-05 23:59:00');
SET IDENTITY_INSERT dbo.Assignments OFF;

-- Submissions
SET IDENTITY_INSERT dbo.Submissions ON;
INSERT INTO dbo.Submissions (SubmissionID, AssignmentID, StudentID, FilePath, Marks, Feedback, SubmittedDate) VALUES
    (1, 1, 4, N'~/Uploads/Submissions/aarav_calculator_001.c',  85.00,
     N'Good implementation. Consider adding input validation.',  '2026-12-20 14:30:00'),
    (2, 2, 4, N'~/Uploads/Submissions/aarav_portfolio_002.zip', NULL, NULL, '2026-12-28 09:15:00'),
    (3, 2, 5, N'~/Uploads/Submissions/priya_portfolio_003.zip', 92.50,
     N'Excellent responsive design! Creative CSS animations.',   '2026-12-22 16:45:00');
SET IDENTITY_INSERT dbo.Submissions OFF;

-- Quizzes
SET IDENTITY_INSERT dbo.Quizzes ON;
INSERT INTO dbo.Quizzes (QuizID, CourseID, Title) VALUES
    (1, 1, N'C Programming Basics Quiz'),
    (2, 2, N'Web Development Fundamentals Quiz'),
    (3, 3, N'SQL and Database Concepts Quiz'),
    (4, 4, N'Networking Concepts Quiz'),
    (5, 5, N'Cybersecurity Awareness Quiz');
SET IDENTITY_INSERT dbo.Quizzes OFF;

-- Questions
SET IDENTITY_INSERT dbo.Questions ON;
INSERT INTO dbo.Questions (QuestionID, QuizID, QuestionText) VALUES
    (1,  1, N'What is the correct syntax for the main function in C?'),
    (2,  1, N'Which data type is used to store decimal numbers in C?'),
    (3,  1, N'What does the printf() function do in C?'),
    (4,  2, N'What does HTML stand for?'),
    (5,  2, N'Which CSS property is used to change the text color?'),
    (6,  2, N'How do you declare a variable in JavaScript using modern syntax?'),
    (7,  3, N'What does SQL stand for?'),
    (8,  3, N'Which SQL command is used to retrieve data from a table?'),
    (9,  3, N'What is the purpose of a primary key in a database table?'),
    (10, 4, N'How many layers are in the OSI model?'),
    (11, 4, N'What does TCP stand for?'),
    (12, 4, N'Which network device operates at Layer 3 of the OSI model?'),
    (13, 5, N'What does CIA stand for in information security?'),
    (14, 5, N'What type of attack floods a server with requests to make it unavailable?'),
    (15, 5, N'What is phishing?');
SET IDENTITY_INSERT dbo.Questions OFF;

-- QuestionOptions (4 per question)
SET IDENTITY_INSERT dbo.QuestionOptions ON;
INSERT INTO dbo.QuestionOptions (OptionID, QuestionID, OptionText, IsCorrect) VALUES
    (1,  1, N'int main() { }',          1),  (2,  1, N'void main[] { }',         0),
    (3,  1, N'function main() { }',     0),  (4,  1, N'def main():',             0),
    (5,  2, N'int',                     0),  (6,  2, N'char',                    0),
    (7,  2, N'float',                   1),  (8,  2, N'boolean',                 0),
    (9,  3, N'Reads input from keyboard',       0),  (10, 3, N'Prints output to the console',    1),
    (11, 3, N'Declares a variable',              0),  (12, 3, N'Creates a loop',                   0),
    (13, 4, N'Hyper Text Markup Language',       1),  (14, 4, N'High Technical Modern Language',   0),
    (15, 4, N'Hyper Transfer Markup Language',   0),  (16, 4, N'Home Tool Markup Language',        0),
    (17, 5, N'font-color',              0),  (18, 5, N'text-color',              0),
    (19, 5, N'color',                   1),  (20, 5, N'text-style',              0),
    (21, 6, N'variable x = 5',          0),  (22, 6, N'let x = 5',              1),
    (23, 6, N'dim x = 5',              0),  (24, 6, N'var: x = 5',             0),
    (25, 7, N'Simple Query Language',         0),  (26, 7, N'Structured Query Language',     1),
    (27, 7, N'Standard Question Language',    0),  (28, 7, N'System Query Language',         0),
    (29, 8, N'GET',       0),  (30, 8, N'FETCH',     0),
    (31, 8, N'SELECT',    1),  (32, 8, N'RETRIEVE',  0),
    (33, 9, N'To store encrypted data',                         0),
    (34, 9, N'To create a backup of the table',                 0),
    (35, 9, N'To uniquely identify each record in a table',     1),
    (36, 9, N'To connect two different databases',              0),
    (37, 10, N'5', 0),  (38, 10, N'6', 0),  (39, 10, N'7', 1),  (40, 10, N'8', 0),
    (41, 11, N'Transfer Control Protocol',      0),
    (42, 11, N'Transmission Control Protocol',  1),
    (43, 11, N'Technical Control Process',      0),
    (44, 11, N'Total Communication Protocol',   0),
    (45, 12, N'Hub',      0),  (46, 12, N'Switch',   0),
    (47, 12, N'Router',   1),  (48, 12, N'Repeater', 0),
    (49, 13, N'Confidentiality, Integrity, Availability',  1),
    (50, 13, N'Control, Information, Access',              0),
    (51, 13, N'Computer, Internet, Authority',             0),
    (52, 13, N'Cyber, Intelligence, Agency',               0),
    (53, 14, N'Phishing',              0),  (54, 14, N'Man-in-the-Middle',       0),
    (55, 14, N'Denial of Service (DoS)', 1),  (56, 14, N'SQL Injection',         0),
    (57, 15, N'A type of computer virus',                                                                   0),
    (58, 15, N'A fraudulent attempt to obtain sensitive information by disguising as a trustworthy entity',  1),
    (59, 15, N'A method of encrypting data for secure transmission',                                        0),
    (60, 15, N'A type of firewall configuration technique',                                                 0);
SET IDENTITY_INSERT dbo.QuestionOptions OFF;

-- QuizAttempts
SET IDENTITY_INSERT dbo.QuizAttempts ON;
INSERT INTO dbo.QuizAttempts (AttemptID, UserID, QuizID, Score, AttemptDate) VALUES
    (1, 4, 1, 66.67, '2026-09-15 10:30:00'),
    (2, 4, 2, 100.00, '2026-09-18 14:00:00'),
    (3, 5, 2, 66.67, '2026-09-16 11:00:00'),
    (4, 5, 4, 100.00, '2026-09-20 09:30:00');
SET IDENTITY_INSERT dbo.QuizAttempts OFF;

-- Announcements
SET IDENTITY_INSERT dbo.Announcements ON;
INSERT INTO dbo.Announcements (AnnouncementID, UserID, Title, Message, DateCreated) VALUES
    (1, 1, N'Welcome to CTEVT LMS',
     N'Welcome to the CTEVT Learning Management System! Explore courses, enroll, and begin your learning journey.',
     '2026-08-01 09:00:00'),
    (2, 2, N'New Course Available: C Programming',
     N'Introduction to C Programming is now available. Enroll today and start building your programming skills!',
     '2026-08-05 10:30:00'),
    (3, 3, N'Assignment Deadline Extended',
     N'The Library Database Schema Design assignment deadline has been extended by one week.',
     '2026-09-01 14:00:00'),
    (4, 2, N'Web Development Tips and Resources',
     N'New CSS Flexbox and JavaScript DOM reference guides added to the Web Development course.',
     '2026-09-10 11:15:00');
SET IDENTITY_INSERT dbo.Announcements OFF;
GO

PRINT '>> All seed data inserted.';
GO

-- =============================================
-- VERIFICATION
-- =============================================
SELECT t.name AS [Table], p.rows AS [Rows]
FROM sys.tables t
INNER JOIN sys.partitions p ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1) AND t.schema_id = SCHEMA_ID('dbo')
ORDER BY t.name;
GO

PRINT '>> Database reset complete. CTEVT_LMS_DB is ready.';
GO
