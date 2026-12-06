-- =============================================
-- CTEVT Learning Management System
-- Database: CTEVT_LMS_DB
--
-- Script:  SeedData.sql
-- Purpose: Clears existing data and re-inserts
--          fresh sample data into all tables.
--          Tables must already exist.
--
-- Target:  Microsoft SQL Server 2016+ / SSMS 2022
-- Run:     Open in SSMS -> New Query -> Execute (F5)
--
-- NOTE: This script DELETES all existing data
--       before inserting seed records.
-- =============================================

USE CTEVT_LMS_DB;
GO

-- =============================================
-- STEP 1: Delete Existing Data
-- Order: Child tables first (reverse dependency)
-- =============================================
PRINT '>> Clearing existing data...';

DELETE FROM dbo.QuizAttempts;
DELETE FROM dbo.QuestionOptions;
DELETE FROM dbo.Questions;
DELETE FROM dbo.Quizzes;
DELETE FROM dbo.Submissions;
DELETE FROM dbo.Assignments;
DELETE FROM dbo.Resources;
DELETE FROM dbo.Enrollments;
DELETE FROM dbo.Lessons;
DELETE FROM dbo.Courses;
DELETE FROM dbo.Announcements;
DELETE FROM dbo.Users;
DELETE FROM dbo.Categories;
DELETE FROM dbo.Roles;

PRINT '>> All data cleared.';
GO

-- =============================================
-- STEP 2: Reset Identity Seeds
-- =============================================
DBCC CHECKIDENT ('Roles',           RESEED, 0); -- DBCC- DATABASE CONSOLE COMMAND (BUILT IN FEATURE TO MANAGE, MAINTAIN AND TROUBLESHOOT DATABASE STRUCTURE
DBCC CHECKIDENT ('Categories',      RESEED, 0);
DBCC CHECKIDENT ('Users',           RESEED, 0);
DBCC CHECKIDENT ('Courses',         RESEED, 0);
DBCC CHECKIDENT ('Lessons',         RESEED, 0);
DBCC CHECKIDENT ('Resources',       RESEED, 0);
DBCC CHECKIDENT ('Enrollments',     RESEED, 0);
DBCC CHECKIDENT ('Assignments',     RESEED, 0);
DBCC CHECKIDENT ('Submissions',     RESEED, 0);
DBCC CHECKIDENT ('Quizzes',         RESEED, 0);
DBCC CHECKIDENT ('Questions',       RESEED, 0);
DBCC CHECKIDENT ('QuestionOptions', RESEED, 0);
DBCC CHECKIDENT ('QuizAttempts',    RESEED, 0);
DBCC CHECKIDENT ('Announcements',   RESEED, 0);

PRINT '>> Identity seeds reset.';
GO

-- =============================================
-- STEP 3: Insert Seed Data
-- =============================================

-- -------------------------------------------------
-- Roles
-- -------------------------------------------------
SET IDENTITY_INSERT dbo.Roles ON;
INSERT INTO dbo.Roles (RoleID, RoleName) VALUES
    (1, N'Admin'),
    (2, N'Tutor'),
    (3, N'Student');
SET IDENTITY_INSERT dbo.Roles OFF;
PRINT '   - Roles: 3 rows';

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
PRINT '   - Categories: 6 rows';

-- -------------------------------------------------
-- Users (with hashed passwords)
-- Algorithm: SHA2_256 over VARCHAR bytes of (password + salt)
-- Passwords: Admin@123, Tutor@123, Student@123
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
PRINT '   - Users: 5 rows';

-- -------------------------------------------------
-- Courses
-- -------------------------------------------------
SET IDENTITY_INSERT dbo.Courses ON;
INSERT INTO dbo.Courses (CourseID, Title, Description, TutorID, CategoryID, Status) VALUES
    (1, N'Introduction to C Programming',
     N'Learn the fundamentals of C programming language including variables, control structures, functions, arrays, and pointers. This course builds a strong foundation for software development.',
     2, 1, N'Active'),
    (2, N'Web Development with HTML CSS and JavaScript',
     N'Master the core technologies of the web. Build responsive websites using HTML5 for structure, CSS3 for styling, and JavaScript for interactivity.',
     2, 2, N'Active'),
    (3, N'Database Design and SQL Server',
     N'Understand relational database concepts, normalization, and SQL Server. Learn to write queries, create stored procedures, and design efficient schemas.',
     3, 3, N'Active'),
    (4, N'Computer Networking Fundamentals',
     N'Explore computer networking including the OSI model, TCP/IP, IP addressing, subnetting, routing, and network security basics.',
     3, 4, N'Active'),
    (5, N'Introduction to Cybersecurity',
     N'Discover information security. Learn about common threats, attack vectors, defensive strategies, cryptography, and security best practices.',
     2, 5, N'Active');
SET IDENTITY_INSERT dbo.Courses OFF;
PRINT '   - Courses: 5 rows';

-- -------------------------------------------------
-- Lessons (3 per course = 15)
-- -------------------------------------------------
SET IDENTITY_INSERT dbo.Lessons ON;
INSERT INTO dbo.Lessons (LessonID, CourseID, Title, Content, VideoURL) VALUES
    (1,  1, N'Introduction to Programming Concepts',
     N'Programming is the process of creating instructions that tell a computer how to perform a task. This lesson introduces fundamental concepts including algorithms, flowcharts, and pseudocode.',
     N'https://www.youtube.com/embed/zOjov-2OZ0E'),
    (2,  1, N'Variables Data Types and Operators',
     N'Variables are named containers for storing data values. In C, every variable must be declared with a data type. Covers int, float, char, double and operators.',
     N'https://www.youtube.com/embed/aIQk1O08zpg'),
    (3,  1, N'Control Structures and Loops',
     N'Control structures determine program flow. Covers if-else, switch-case, for loops, while loops, and do-while loops.',
     NULL),
    (4,  2, N'HTML5 Fundamentals and Document Structure',
     N'HTML5 is the standard markup language for web pages. Covers document structure, semantic elements, headings, links, images, lists, and tables.',
     N'https://www.youtube.com/embed/UB1O30fR-EE'),
    (5,  2, N'CSS3 Styling and Layouts',
     N'CSS3 controls visual presentation. Covers selectors, box model, colors, typography, Flexbox, Grid, and responsive design.',
     N'https://www.youtube.com/embed/yfoY53QXEnI'),
    (6,  2, N'JavaScript Basics and DOM Manipulation',
     N'JavaScript adds interactivity. Covers variables, data types, functions, events, and the Document Object Model.',
     NULL),
    (7,  3, N'Introduction to Relational Databases',
     N'Relational databases store data in structured tables. Introduces primary keys, foreign keys, and entity relationships.',
     N'https://www.youtube.com/embed/wR0jg0eQsZA'),
    (8,  3, N'SQL Queries and Statements',
     N'SQL is the standard database language. Covers SELECT, INSERT, UPDATE, DELETE with WHERE, JOINs, GROUP BY, and ORDER BY.',
     NULL),
    (9,  3, N'Database Normalization and Design',
     N'Normalization reduces redundancy and improves integrity. Covers 1NF, 2NF, 3NF and Entity-Relationship diagram design.',
     NULL),
    (10, 4, N'Introduction to Computer Networks',
     N'Computer networks connect devices to share resources. Covers LAN, WAN, MAN, topologies, and transmission media.',
     N'https://www.youtube.com/embed/3QhU9jd03a0'),
    (11, 4, N'OSI Model and TCP IP Protocol Suite',
     N'The OSI model divides communication into seven layers. Maps each layer to the four-layer TCP/IP model.',
     NULL),
    (12, 4, N'IP Addressing and Subnetting',
     N'IP addresses uniquely identify devices. Covers IPv4 classes, subnet masks, and subnetting calculations.',
     NULL),
    (13, 5, N'Introduction to Information Security',
     N'Information security protects data from unauthorized access. Introduces the CIA triad, security policies, and risk management.',
     N'https://www.youtube.com/embed/inWWhr5tnEA'),
    (14, 5, N'Common Cyber Threats and Attacks',
     N'Understanding threats is the first step to defense. Covers malware, social engineering, phishing, DDoS, and SQL injection.',
     NULL),
    (15, 5, N'Network Security Fundamentals',
     N'Securing networks requires multiple layers. Covers firewalls, IDS, VPN, SSL/TLS, and network security best practices.',
     NULL);
SET IDENTITY_INSERT dbo.Lessons OFF;
PRINT '   - Lessons: 15 rows';

-- -------------------------------------------------
-- Resources
-- -------------------------------------------------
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
PRINT '   - Resources: 7 rows';

-- -------------------------------------------------
-- Enrollments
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
PRINT '   - Enrollments: 6 rows';

-- -------------------------------------------------
-- Assignments
-- -------------------------------------------------
SET IDENTITY_INSERT dbo.Assignments ON;
INSERT INTO dbo.Assignments (AssignmentID, CourseID, Title, Description, Deadline) VALUES
    (1, 1, N'Build a Calculator in C',
     N'Write a C program that implements a simple calculator supporting addition, subtraction, multiplication, and division. Use functions for each operation and handle division by zero errors.',
     '2027-01-15 23:59:00'),
    (2, 2, N'Personal Portfolio Website',
     N'Create a responsive personal portfolio website using HTML5, CSS3, and JavaScript. Include sections for About, Skills, Projects, and Contact.',
     '2027-01-20 23:59:00'),
    (3, 3, N'Library Database Schema Design',
     N'Design a normalized relational database schema for a library management system. Include ER diagrams, CREATE statements, and sample queries.',
     '2027-01-25 23:59:00'),
    (4, 4, N'Network Topology Design Project',
     N'Design a network topology for a small office with 50 workstations. Include IP addressing scheme with subnetting and a network diagram.',
     '2027-02-01 23:59:00'),
    (5, 5, N'Security Vulnerability Assessment Report',
     N'Conduct a simulated vulnerability assessment. Document at least 5 vulnerabilities, explain impact, and propose mitigation strategies.',
     '2027-02-05 23:59:00');
SET IDENTITY_INSERT dbo.Assignments OFF;
PRINT '   - Assignments: 5 rows';

-- -------------------------------------------------
-- Submissions
-- -------------------------------------------------
SET IDENTITY_INSERT dbo.Submissions ON;
INSERT INTO dbo.Submissions (SubmissionID, AssignmentID, StudentID, FilePath, Marks, Feedback, SubmittedDate) VALUES
    (1, 1, 4, N'~/Uploads/Submissions/aarav_calculator_001.c',
     85.00, N'Good implementation. Functions are well-structured. Consider adding input validation.', '2026-12-20 14:30:00'),
    (2, 2, 4, N'~/Uploads/Submissions/aarav_portfolio_002.zip',
     NULL, NULL, '2026-12-28 09:15:00'),
    (3, 2, 5, N'~/Uploads/Submissions/priya_portfolio_003.zip',
     92.50, N'Excellent responsive design! Very creative use of CSS animations.', '2026-12-22 16:45:00');
SET IDENTITY_INSERT dbo.Submissions OFF;
PRINT '   - Submissions: 3 rows';

-- -------------------------------------------------
-- Quizzes
-- -------------------------------------------------
SET IDENTITY_INSERT dbo.Quizzes ON;
INSERT INTO dbo.Quizzes (QuizID, CourseID, Title) VALUES
    (1, 1, N'C Programming Basics Quiz'),
    (2, 2, N'Web Development Fundamentals Quiz'),
    (3, 3, N'SQL and Database Concepts Quiz'),
    (4, 4, N'Networking Concepts Quiz'),
    (5, 5, N'Cybersecurity Awareness Quiz');
SET IDENTITY_INSERT dbo.Quizzes OFF;
PRINT '   - Quizzes: 5 rows';

-- -------------------------------------------------
-- Questions (3 per quiz = 15)
-- -------------------------------------------------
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
PRINT '   - Questions: 15 rows';

-- -------------------------------------------------
-- QuestionOptions (4 per question = 60)
-- -------------------------------------------------
SET IDENTITY_INSERT dbo.QuestionOptions ON;
INSERT INTO dbo.QuestionOptions (OptionID, QuestionID, OptionText, IsCorrect) VALUES
    -- Q1
    (1,  1, N'int main() { }',          1),
    (2,  1, N'void main[] { }',         0),
    (3,  1, N'function main() { }',     0),
    (4,  1, N'def main():',             0),
    -- Q2
    (5,  2, N'int',                     0),
    (6,  2, N'char',                    0),
    (7,  2, N'float',                   1),
    (8,  2, N'boolean',                 0),
    -- Q3
    (9,  3, N'Reads input from keyboard',         0),
    (10, 3, N'Prints output to the console',      1),
    (11, 3, N'Declares a variable',                0),
    (12, 3, N'Creates a loop',                     0),
    -- Q4
    (13, 4, N'Hyper Text Markup Language',         1),
    (14, 4, N'High Technical Modern Language',     0),
    (15, 4, N'Hyper Transfer Markup Language',     0),
    (16, 4, N'Home Tool Markup Language',          0),
    -- Q5
    (17, 5, N'font-color',              0),
    (18, 5, N'text-color',              0),
    (19, 5, N'color',                   1),
    (20, 5, N'text-style',              0),
    -- Q6
    (21, 6, N'variable x = 5',          0),
    (22, 6, N'let x = 5',              1),
    (23, 6, N'dim x = 5',              0),
    (24, 6, N'var: x = 5',             0),
    -- Q7
    (25, 7, N'Simple Query Language',           0),
    (26, 7, N'Structured Query Language',       1),
    (27, 7, N'Standard Question Language',      0),
    (28, 7, N'System Query Language',           0),
    -- Q8
    (29, 8, N'GET',                     0),
    (30, 8, N'FETCH',                   0),
    (31, 8, N'SELECT',                  1),
    (32, 8, N'RETRIEVE',               0),
    -- Q9
    (33, 9, N'To store encrypted data',                            0),
    (34, 9, N'To create a backup of the table',                    0),
    (35, 9, N'To uniquely identify each record in a table',        1),
    (36, 9, N'To connect two different databases',                 0),
    -- Q10
    (37, 10, N'5',  0),
    (38, 10, N'6',  0),
    (39, 10, N'7',  1),
    (40, 10, N'8',  0),
    -- Q11
    (41, 11, N'Transfer Control Protocol',          0),
    (42, 11, N'Transmission Control Protocol',      1),
    (43, 11, N'Technical Control Process',          0),
    (44, 11, N'Total Communication Protocol',       0),
    -- Q12
    (45, 12, N'Hub',                    0),
    (46, 12, N'Switch',                 0),
    (47, 12, N'Router',                 1),
    (48, 12, N'Repeater',              0),
    -- Q13
    (49, 13, N'Confidentiality, Integrity, Availability',    1),
    (50, 13, N'Control, Information, Access',                0),
    (51, 13, N'Computer, Internet, Authority',               0),
    (52, 13, N'Cyber, Intelligence, Agency',                 0),
    -- Q14
    (53, 14, N'Phishing',                           0),
    (54, 14, N'Man-in-the-Middle',                  0),
    (55, 14, N'Denial of Service (DoS)',            1),
    (56, 14, N'SQL Injection',                      0),
    -- Q15
    (57, 15, N'A type of computer virus',                                                                   0),
    (58, 15, N'A fraudulent attempt to obtain sensitive information by disguising as a trustworthy entity',  1),
    (59, 15, N'A method of encrypting data for secure transmission',                                        0),
    (60, 15, N'A type of firewall configuration technique',                                                 0);
SET IDENTITY_INSERT dbo.QuestionOptions OFF;
PRINT '   - QuestionOptions: 60 rows';

-- -------------------------------------------------
-- QuizAttempts
-- -------------------------------------------------
SET IDENTITY_INSERT dbo.QuizAttempts ON;
INSERT INTO dbo.QuizAttempts (AttemptID, UserID, QuizID, Score, AttemptDate) VALUES
    (1, 4, 1, 66.67, '2026-09-15 10:30:00'),
    (2, 4, 2, 100.00, '2026-09-18 14:00:00'),
    (3, 5, 2, 66.67, '2026-09-16 11:00:00'),
    (4, 5, 4, 100.00, '2026-09-20 09:30:00');
SET IDENTITY_INSERT dbo.QuizAttempts OFF;
PRINT '   - QuizAttempts: 4 rows';

-- -------------------------------------------------
-- Announcements
-- -------------------------------------------------
SET IDENTITY_INSERT dbo.Announcements ON;
INSERT INTO dbo.Announcements (AnnouncementID, UserID, Title, Message, DateCreated) VALUES
    (1, 1, N'Welcome to CTEVT LMS',
     N'Welcome to the CTEVT Learning Management System! Explore available courses, enroll in subjects of your interest, and begin your learning journey. Contact the system administrator for any technical issues.',
     '2026-08-01 09:00:00'),
    (2, 2, N'New Course Available: C Programming',
     N'A new course on Introduction to C Programming is now available. This covers variables, control structures, functions, and pointers. Enroll today!',
     '2026-08-05 10:30:00'),
    (3, 3, N'Assignment Deadline Extended',
     N'The deadline for the Library Database Schema Design assignment has been extended by one week. Use the extra time to refine your ER diagrams and SQL scripts.',
     '2026-09-01 14:00:00'),
    (4, 2, N'Web Development Tips and Resources',
     N'New CSS Flexbox and JavaScript DOM reference guides have been added to the Web Development course lessons. Check them out!',
     '2026-09-10 11:15:00');
SET IDENTITY_INSERT dbo.Announcements OFF;
PRINT '   - Announcements: 4 rows';
GO

-- =============================================
-- VERIFICATION
-- =============================================
PRINT '';
PRINT '>> Seed data insertion complete.';
PRINT '';

SELECT t.name AS [Table], p.rows AS [Rows]
FROM sys.tables t
INNER JOIN sys.partitions p ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1) AND t.schema_id = SCHEMA_ID('dbo')
ORDER BY t.name;
GO
