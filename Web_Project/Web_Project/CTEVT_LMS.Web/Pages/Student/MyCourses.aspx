<%@ Page Language="C#" MasterPageFile="~/Masterpages/Student.master" AutoEventWireup="true" CodeBehind="MyCourses.aspx.cs" Inherits="CTEVT_LMS.Web.StudentMyCourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>My Courses</h2>
        <p>Courses you are enrolled in</p>
    </div>

    <div class="row g-4">
        <asp:Repeater ID="rptCourses" runat="server">
            <ItemTemplate>
                <div class="col-md-6 col-lg-4">
                    <div class="course-card">
                        <div class="card-header-img" style='background:linear-gradient(135deg, hsl(<%# (int)Eval("CourseID") * 50 % 360 %>,60%,45%), hsl(<%# ((int)Eval("CourseID")*50+40)%360 %>,70%,55%));'>
                            <i class="bi bi-journal-code"></i>
                        </div>
                        <div class="card-body">
                            <h5 class="card-title"><%# Eval("CourseName") %></h5>
                            <div class="card-meta">
                                <span><i class="bi bi-calendar"></i> <%# Eval("EnrolledDate", "{0:MMM dd, yyyy}") %></span>
                            </div>
                        </div>
                        <div class="card-footer d-flex gap-2">
                            <a class="btn btn-primary btn-sm flex-fill" href='<%# ResolveUrl("~/Pages/Student/LessonView.aspx?courseId=" + Eval("CourseID")) %>'>
                                <i class="bi bi-play-circle me-1"></i>Continue Learning
                            </a>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
        <div class="empty-state">
            <i class="bi bi-book"></i>
            <h5>No Courses Yet</h5>
            <p>You haven't enrolled in any courses. Start exploring!</p>
            <a href="<%=ResolveUrl("~/Pages/BrowseCourses.aspx")%>" class="btn btn-primary"><i class="bi bi-search me-1"></i>Browse Courses</a>
        </div>
    </asp:Panel>
</asp:Content>
