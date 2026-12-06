<%@ Page Language="C#" MasterPageFile="~/Masterpages/Tutor.master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="CTEVT_LMS.Web.TutorDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>Tutor Dashboard</h2>
        <p>Welcome back, <asp:Label ID="lblName" runat="server" CssClass="fw-semibold" />!</p>
    </div>

    <div class="row g-4 mb-4">
        <div class="col-md-3 col-6">
            <div class="stat-card"><div class="d-flex align-items-center gap-3">
                <div class="stat-icon blue"><i class="bi bi-book"></i></div>
                <div><div class="stat-value"><asp:Label ID="lblCourses" runat="server" Text="0" /></div><div class="stat-label">My Courses</div></div>
            </div></div>
        </div>
        <div class="col-md-3 col-6">
            <div class="stat-card"><div class="d-flex align-items-center gap-3">
                <div class="stat-icon green"><i class="bi bi-people"></i></div>
                <div><div class="stat-value"><asp:Label ID="lblStudents" runat="server" Text="0" /></div><div class="stat-label">Total Students</div></div>
            </div></div>
        </div>
        <div class="col-md-3 col-6">
            <div class="stat-card"><div class="d-flex align-items-center gap-3">
                <div class="stat-icon orange"><i class="bi bi-file-earmark-check"></i></div>
                <div><div class="stat-value"><asp:Label ID="lblPending" runat="server" Text="0" /></div><div class="stat-label">To Grade</div></div>
            </div></div>
        </div>
        <div class="col-md-3 col-6">
            <div class="stat-card"><div class="d-flex align-items-center gap-3">
                <div class="stat-icon red"><i class="bi bi-megaphone"></i></div>
                <div><div class="stat-value"><asp:Label ID="lblAnnouncements" runat="server" Text="0" /></div><div class="stat-label">Announcements</div></div>
            </div></div>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-lg-7">
            <div class="content-card">
                <div class="card-header-custom">
                    <h5><i class="bi bi-book me-2"></i>My Courses</h5>
                    <a href="<%=ResolveUrl("~/Pages/Tutor/CreateCourse.aspx")%>" class="btn btn-sm btn-primary"><i class="bi bi-plus me-1"></i>New</a>
                </div>
                <div class="card-body-custom p-0">
                    <asp:Repeater ID="rptCourses" runat="server">
                        <ItemTemplate>
                            <div class="d-flex align-items-center p-3 border-bottom">
                                <div class="me-3">
                                    <div style="width:44px;height:44px;border-radius:var(--radius);background:linear-gradient(135deg,var(--primary),var(--accent));display:flex;align-items:center;justify-content:center;color:#fff;"><i class="bi bi-journal-code"></i></div>
                                </div>
                                <div class="flex-fill">
                                    <h6 class="mb-0"><%# Eval("Title") %></h6>
                                    <small class="text-muted"><%# Eval("EnrollmentCount") %> students · <%# Eval("LessonCount") %> lessons</small>
                                </div>
                                <a href='<%# ResolveUrl("~/Pages/Tutor/ManageLessons.aspx?courseId=" + Eval("CourseID")) %>' class="btn btn-sm btn-outline-primary">Manage</a>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:Panel ID="pnlNoCourses" runat="server" Visible="false">
                        <div class="empty-state py-4"><i class="bi bi-book"></i><p>Create your first course!</p></div>
                    </asp:Panel>
                </div>
            </div>
        </div>
        <div class="col-lg-5">
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-megaphone me-2"></i>Recent Announcements</h5></div>
                <div class="card-body-custom p-0">
                    <asp:Repeater ID="rptAnnouncements" runat="server">
                        <ItemTemplate>
                            <div class="p-3 border-bottom">
                                <h6 class="mb-1" style="font-size:0.9rem;"><%# Eval("Title") %></h6>
                                <small class="text-muted"><%# Eval("DateCreated", "{0:MMM dd, yyyy}") %></small>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
