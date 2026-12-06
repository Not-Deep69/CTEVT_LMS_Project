# CTEVT Learning Management System (CTEVT LMS)

A complete web-based Learning Management System built for CTEVT using ASP.NET Web Forms, C#, and SQL Server.

## Technology Stack

| Layer | Technology |
|-------|-----------|
| **Frontend** | ASP.NET Web Forms, Bootstrap 5, Custom CSS |
| **Backend** | C# (.NET Framework 4.8) |
| **Database** | Microsoft SQL Server 2022 |
| **Architecture** | 4-Layer (Models → DAL → BLL → Web) |
| **IDE** | Visual Studio Community 2022 |

## Project Structure

```
CTEVT_LMS.sln
├── CTEVT_LMS.Models/     # 14 POCO model classes
├── CTEVT_LMS.DAL/        # 15 Data Access Layer files (ADO.NET)
├── CTEVT_LMS.BLL/        # 8 Business Logic Layer files
├── CTEVT_LMS.Web/         # ASP.NET Web Forms UI
│   ├── Masterpages/       # 4 master pages (Site, Student, Tutor, Admin)
│   ├── Content/           # Site.css design system
│   ├── Pages/
│   │   ├── Account/       # Login, Register, Logout
│   │   ├── Student/       # 8 pages (Dashboard, MyCourses, LessonView, etc.)
│   │   ├── Tutor/         # 8 pages (Dashboard, CreateCourse, ManageLessons, etc.)
│   │   └── Admin/         # 6 pages (Dashboard, ManageUsers, ManageCourses, etc.)
│   ├── Default.aspx       # Landing page
│   ├── BrowseCourses.aspx
│   └── CourseDetail.aspx
└── Database/
    └── CreateDatabase.sql  # Complete schema + seed data
```

## Setup Instructions

### Prerequisites
- Visual Studio Community 2022
- SQL Server 2022 (or SQL Server Express)
- SQL Server Management Studio (SSMS) 2022
- .NET Framework 4.8

### Step 1: Create the Database

1. Open **SQL Server Management Studio (SSMS)**
2. Connect to your local SQL Server instance
3. Open `Database/CreateDatabase.sql`
4. Execute the entire script (F5)
5. This creates the `CTEVT_LMS` database with all tables, indexes, and seed data

### Step 2: Configure Connection String

1. Open `CTEVT_LMS.Web/Web.config`
2. Update the connection string if needed:

```xml
<connectionStrings>
    <add name="CTEVT_LMS"
         connectionString="Server=.;Database=CTEVT_LMS;Integrated Security=True;"
         providerName="System.Data.SqlClient" />
</connectionStrings>
```

- `Server=.` uses the default local instance
- `Integrated Security=True` uses Windows Authentication

### Step 3: Open and Build

1. Open `CTEVT_LMS.sln` in Visual Studio 2022
2. Build the solution: **Build → Build Solution** (Ctrl+Shift+B)
3. Run with: **Debug → Start Debugging** (F5)

### Step 4: Login

**Default Admin Account:**
- Email: `admin@ctevt.edu.np`
- Password: `Admin@123`

**Sample Tutor Account:**
- Email: `ram.tutor@ctevt.edu.np`
- Password: `Tutor@123`

**Sample Student Account:**
- Email: `sita.student@ctevt.edu.np`
- Password: `Student@123`

## Features

### Student Module
- Dashboard with enrollment stats and quiz scores
- Browse and enroll in courses
- View lessons with video content and downloadable resources
- Submit assignments with file upload
- Take quizzes with auto-scoring
- Track progress (quiz scores, assignment grades)
- Profile management with password change

### Tutor Module
- Dashboard with course and grading statistics
- Create and manage courses
- Add lessons with video URLs and resource uploads
- Create assignments and grade submissions
- Create quizzes with multiple-choice questions
- Post announcements
- Profile management

### Admin Module
- System-wide dashboard with user/course statistics
- Manage all users (activate/deactivate)
- Manage all courses (enable/disable)
- Manage course categories
- Post system-wide announcements
- Profile management

## Security

- Passwords stored as SHA-256 hash + random 32-character salt
- No plain text passwords anywhere
- Role-based access control via session and master page guards
- File upload validation (extension, size limits)
- Parameterized SQL queries to prevent SQL injection
- Input validation on all forms

## Database Design

The database includes 11 tables:
- **Roles** — System roles (Admin, Tutor, Student)
- **Users** — All system users with hashed passwords
- **Categories** — Course categories
- **Courses** — Course catalog
- **Enrollments** — Student-course mappings
- **Lessons** — Course content
- **Resources** — Downloadable files per lesson
- **Assignments** — Course assignments with deadlines
- **Submissions** — Student assignment submissions with grading
- **Quizzes** — Quiz definitions
- **Questions** — Quiz questions with options
- **QuestionOptions** — Multiple choice options
- **QuizAttempts** — Student quiz attempt scores
- **Announcements** — System/tutor announcements

## Group Members

_Add your group member names here_

---

**CTEVT LMS** — Developed as a Web Applications Programming Group Assignment
