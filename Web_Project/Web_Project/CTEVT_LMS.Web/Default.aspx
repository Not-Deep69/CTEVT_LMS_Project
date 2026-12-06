<%@ Page Language="C#" MasterPageFile="~/Masterpages/Site.master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CTEVT_LMS.Web.DefaultPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <meta name="description" content="CTEVT Learning Management System - Access quality technical education courses online." />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Hero Section -->
    <section class="lms-hero">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-7">
                    <h1>Empowering Technical<br />Education in Nepal</h1>
                    <p class="mb-4">Access quality courses in programming, web development, networking, and cybersecurity. Learn from expert tutors at your own pace.</p>
                    <div class="d-flex gap-3 flex-wrap">
                        <a class="btn btn-light btn-lg" href="<%=ResolveUrl("~/Pages/BrowseCourses.aspx")%>">
                            Browse Courses
                        </a>
                        <a class="btn btn-outline-light btn-lg" href="<%=ResolveUrl("~/Pages/Account/Register.aspx")%>">
                            Join Now
                        </a>
                    </div>
                </div>
                <div class="col-lg-5 d-none d-lg-flex justify-content-center">
                    <div style="font-size: 10rem; opacity: 0.15;"><i class="bi bi-mortarboard-fill"></i></div>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Bar -->
    <section class="stats-bar">
        <div class="container">
            <div class="row text-center">
                <div class="col-6 col-md-3">
                    <div class="stat-item">
                        <div class="stat-number"><asp:Label ID="lblCourseCount" runat="server" Text="0" /></div>
                        <div class="stat-label">Courses</div>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="stat-item">
                        <div class="stat-number"><asp:Label ID="lblStudentCount" runat="server" Text="0" /></div>
                        <div class="stat-label">Students</div>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="stat-item">
                        <div class="stat-number"><asp:Label ID="lblTutorCount" runat="server" Text="0" /></div>
                        <div class="stat-label">Tutors</div>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="stat-item">
                        <div class="stat-number"><asp:Label ID="lblEnrollCount" runat="server" Text="0" /></div>
                        <div class="stat-label">Enrollments</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Featured Courses -->
    <section class="py-5">
        <div class="container">
            <div class="text-center mb-4">
                <h2 class="section-title">Featured Courses</h2>
                <p class="section-subtitle">Explore our most popular courses</p>
            </div>
            <div class="row g-4">
                <asp:Repeater ID="rptCourses" runat="server">
                    <ItemTemplate>
                        <div class="col-md-6 col-lg-4">
                            <div class="course-card">
                                <div class="card-header-img">
                                    <i class="bi bi-journal-code"></i>
                                </div>
                                <div class="card-body">
                                    <h5 class="card-title"><%# Eval("Title") %></h5>
                                    <p class="card-text"><%# Eval("Description") != null && Eval("Description").ToString().Length > 100 ? Eval("Description").ToString().Substring(0, 100) + "..." : Eval("Description") %></p>
                                    <div class="card-meta">
                                        <span><i class="bi bi-person"></i> <%# Eval("TutorName") %></span>
                                        <span><i class="bi bi-folder"></i> <%# Eval("CategoryName") %></span>
                                        <span><i class="bi bi-people"></i> <%# Eval("EnrollmentCount") %></span>
                                    </div>
                                </div>
                                <div class="card-footer">
                                    <a class="btn btn-primary btn-sm w-100" href='<%# ResolveUrl("~/Pages/CourseDetail.aspx?id=" + Eval("CourseID")) %>'>
                                        <i class="bi bi-arrow-right me-1"></i>View Course
                                    </a>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <div class="text-center mt-4">
                <a class="btn btn-outline-primary" href="<%=ResolveUrl("~/Pages/BrowseCourses.aspx")%>">
                    View All Courses <i class="bi bi-arrow-right ms-1"></i>
                </a>
            </div>
        </div>
    </section>

    <!-- Recent Announcements -->
    <section class="py-5" style="background: var(--card-bg);">
        <div class="container">
            <div class="text-center mb-4">
                <h2 class="section-title">Latest Announcements</h2>
                <p class="section-subtitle">Stay updated with the latest news</p>
            </div>
            <div class="row g-4">
                <asp:Repeater ID="rptAnnouncements" runat="server">
                    <ItemTemplate>
                        <div class="col-md-6">
                            <div class="content-card">
                                <div class="card-body-custom">
                                    <h5 class="mb-2"><%# Eval("Title") %></h5>
                                    <p class="text-muted mb-2" style="font-size:0.9rem;"><%# Eval("Message") %></p>
                                    <small class="text-muted">
                                        <i class="bi bi-person me-1"></i><%# Eval("AuthorName") %> &middot;
                                        <i class="bi bi-calendar me-1"></i><%# Eval("DateCreated", "{0:MMM dd, yyyy}") %>
                                    </small>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="py-5 text-center" style="background: linear-gradient(135deg, #1e40af, #2563eb);">
        <div class="container">
            <h2 class="text-white mb-3">Ready to Start Learning?</h2>
            <p class="text-white-50 mb-4">Join thousands of students advancing their careers through CTEVT LMS.</p>
            <a class="btn btn-light btn-lg px-5" href="<%=ResolveUrl("~/Pages/Account/Register.aspx")%>">
                Get Started Free
            </a>
        </div>
    </section>
</asp:Content>
