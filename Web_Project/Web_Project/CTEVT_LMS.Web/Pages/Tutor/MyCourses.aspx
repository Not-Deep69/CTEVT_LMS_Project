<%@ Page Language="C#" MasterPageFile="~/Masterpages/Tutor.master" AutoEventWireup="true" CodeBehind="MyCourses.aspx.cs" Inherits="CTEVT_LMS.Web.TutorMyCourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header d-flex justify-content-between align-items-center">
        <div><h2>My Courses</h2><p>Manage your created courses</p></div>
        <a href="<%=ResolveUrl("~/Pages/Tutor/CreateCourse.aspx")%>" class="btn btn-primary"><i class="bi bi-plus-circle me-1"></i>Create Course</a>
    </div>

    <div class="row g-4">
        <asp:Repeater ID="rptCourses" runat="server">
            <ItemTemplate>
                <div class="col-md-6 col-lg-4">
                    <div class="course-card">
                        <div class="card-header-img" style='background:linear-gradient(135deg,hsl(<%# (int)Eval("CourseID")*50%360 %>,60%,45%),hsl(<%# ((int)Eval("CourseID")*50+40)%360 %>,70%,55%));'>
                            <i class="bi bi-journal-code"></i>
                        </div>
                        <div class="card-body">
                            <h5 class="card-title"><%# Eval("Title") %></h5>
                            <p class="card-text text-muted small"><%# Eval("CategoryName") %></p>
                            <div class="card-meta">
                                <span><i class="bi bi-people"></i> <%# Eval("EnrollmentCount") %> students</span>
                                <span><i class="bi bi-journal"></i> <%# Eval("LessonCount") %> lessons</span>
                            </div>
                        </div>
                        <div class="card-footer">
                            <div class="d-flex gap-2 flex-wrap">
                                <a class="btn btn-sm btn-primary flex-fill" href='<%# ResolveUrl("~/Pages/Tutor/ManageLessons.aspx?courseId=" + Eval("CourseID")) %>'><i class="bi bi-journal-text me-1"></i>Lessons</a>
                                <a class="btn btn-sm btn-outline-primary flex-fill" href='<%# ResolveUrl("~/Pages/Tutor/Assignments.aspx?courseId=" + Eval("CourseID")) %>'><i class="bi bi-file-earmark me-1"></i>Assign</a>
                                <a class="btn btn-sm btn-outline-primary flex-fill" href='<%# ResolveUrl("~/Pages/Tutor/ManageQuizzes.aspx?courseId=" + Eval("CourseID")) %>'><i class="bi bi-question-circle me-1"></i>Quiz</a>
                            </div>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
    <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
        <div class="empty-state"><i class="bi bi-book"></i><h5>No Courses Yet</h5><p>Create your first course to get started.</p>
            <a href="<%=ResolveUrl("~/Pages/Tutor/CreateCourse.aspx")%>" class="btn btn-primary">Create Course</a></div>
    </asp:Panel>
</asp:Content>
