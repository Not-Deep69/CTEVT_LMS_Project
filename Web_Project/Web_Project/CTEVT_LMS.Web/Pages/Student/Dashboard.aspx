<%@ Page Language="C#" MasterPageFile="~/Masterpages/Student.master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="CTEVT_LMS.Web.StudentDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>Dashboard</h2>
        <p>Welcome back, <asp:Label ID="lblName" runat="server" CssClass="fw-semibold" />!</p>
    </div>

    <!-- Stats -->
    <div class="row g-4 mb-4">
        <div class="col-md-3 col-6">
            <div class="stat-card">
                <div class="d-flex align-items-center gap-3">
                    <div class="stat-icon blue"><i class="bi bi-book"></i></div>
                    <div>
                        <div class="stat-value"><asp:Label ID="lblCourses" runat="server" Text="0" /></div>
                        <div class="stat-label">Enrolled Courses</div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="stat-card">
                <div class="d-flex align-items-center gap-3">
                    <div class="stat-icon green"><i class="bi bi-check-circle"></i></div>
                    <div>
                        <div class="stat-value"><asp:Label ID="lblQuizzes" runat="server" Text="0" /></div>
                        <div class="stat-label">Quizzes Taken</div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="stat-card">
                <div class="d-flex align-items-center gap-3">
                    <div class="stat-icon orange"><i class="bi bi-file-earmark-text"></i></div>
                    <div>
                        <div class="stat-value"><asp:Label ID="lblSubmissions" runat="server" Text="0" /></div>
                        <div class="stat-label">Submissions</div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="stat-card">
                <div class="d-flex align-items-center gap-3">
                    <div class="stat-icon red"><i class="bi bi-trophy"></i></div>
                    <div>
                        <div class="stat-value"><asp:Label ID="lblAvgScore" runat="server" Text="—" /></div>
                        <div class="stat-label">Avg Quiz Score</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-4">
        <!-- My Courses -->
        <div class="col-lg-8">
            <div class="content-card">
                <div class="card-header-custom">
                    <h5><i class="bi bi-book me-2"></i>My Courses</h5>
                    <a href="<%=ResolveUrl("~/Pages/Student/MyCourses.aspx")%>" class="btn btn-sm btn-outline-primary">View All</a>
                </div>
                <div class="card-body-custom p-0">
                    <asp:Repeater ID="rptCourses" runat="server">
                        <ItemTemplate>
                            <div class="d-flex align-items-center p-3 border-bottom">
                                <div class="me-3">
                                    <div style="width:44px;height:44px;border-radius:var(--radius);background:linear-gradient(135deg,var(--primary),var(--accent));display:flex;align-items:center;justify-content:center;color:#fff;">
                                        <i class="bi bi-journal-code"></i>
                                    </div>
                                </div>
                                <div class="flex-fill">
                                    <h6 class="mb-0"><%# Eval("CourseName") %></h6>
                                    <small class="text-muted">Enrolled <%# Eval("EnrolledDate", "{0:MMM dd, yyyy}") %></small>
                                </div>
                                <a href='<%# ResolveUrl("~/Pages/Student/MyCourses.aspx") %>' class="btn btn-sm btn-outline-primary">Open</a>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:Panel ID="pnlNoCourses" runat="server" Visible="false">
                        <div class="empty-state py-4">
                            <i class="bi bi-book"></i>
                            <p>You haven't enrolled in any courses yet.</p>
                            <a href="<%=ResolveUrl("~/Pages/BrowseCourses.aspx")%>" class="btn btn-primary btn-sm">Browse Courses</a>
                        </div>
                    </asp:Panel>
                </div>
            </div>
        </div>

        <!-- Announcements -->
        <div class="col-lg-4">
            <div class="content-card">
                <div class="card-header-custom">
                    <h5><i class="bi bi-megaphone me-2"></i>Announcements</h5>
                </div>
                <div class="card-body-custom p-0">
                    <asp:Repeater ID="rptAnnouncements" runat="server">
                        <ItemTemplate>
                            <div class="p-3 border-bottom">
                                <h6 class="mb-1" style="font-size:0.9rem;"><%# Eval("Title") %></h6>
                                <p class="text-muted small mb-1"><%# Eval("Message").ToString().Length > 80 ? Eval("Message").ToString().Substring(0,80) + "..." : Eval("Message") %></p>
                                <small class="text-muted"><%# Eval("DateCreated", "{0:MMM dd}") %></small>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
