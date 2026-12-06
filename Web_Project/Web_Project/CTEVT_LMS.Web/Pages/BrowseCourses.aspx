<%@ Page Language="C#" MasterPageFile="~/Masterpages/Site.master" AutoEventWireup="true" CodeBehind="BrowseCourses.aspx.cs" Inherits="CTEVT_LMS.Web.BrowseCoursesPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <title>Browse Courses_CTEVT LMS</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5 fade-in-up">
        <div class="text-center mb-4">
            <h2 class="section-title">Browse Courses</h2>
            <p class="section-subtitle">Discover courses that match your learning goals</p>
        </div>

       <!-- Search & Filter Bar -->
        <div class="content-card mb-4">
            <div class="card-body-custom">
                <div class="row g-3 align-items-end">
                    <div class="col-md-5">
                        <label class="form-label fw-medium">Search</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-search"></i></span>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by title or description..." />
                        </div>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-medium">Category</label>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select" AppendDataBoundItems="true">
                            <asp:ListItem Value="0" Text="All Categories" />
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary w-100" OnClick="btnSearch_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Results Count -->
        <p class="text-muted mb-3"><asp:Label ID="lblResultCount" runat="server" /></p>

        <!-- Course Grid -->
        <div class="row g-4">
            <asp:Repeater ID="rptCourses" runat="server">
                <ItemTemplate>
                    <div class="col-md-6 col-lg-4">
                        <div class="course-card">
                            <div class="card-header-img" style='background: linear-gradient(135deg, hsl(<%# (int)Eval("CourseID") * 50 % 360 %>, 60%, 45%), hsl(<%# ((int)Eval("CourseID") * 50 + 40) % 360 %>, 70%, 55%));'>
                                <i class="bi bi-journal-code"></i>
                            </div>
                            <div class="card-body">
                                <h5 class="card-title"><%# Eval("Title") %></h5>
                                <p class="card-text"><%# Eval("Description") != null && Eval("Description").ToString().Length > 120 ? Eval("Description").ToString().Substring(0, 120) + "..." : Eval("Description") %></p>
                                <div class="card-meta">
                                    <span><i class="bi bi-person"></i> <%# Eval("TutorName") %></span>
                                    <span><i class="bi bi-folder"></i> <%# Eval("CategoryName") %></span>
                                    <span><i class="bi bi-people"></i> <%# Eval("EnrollmentCount") %> enrolled</span>
                                </div>
                            </div>
                            <div class="card-footer d-flex gap-2">
                                <a class="btn btn-primary btn-sm flex-fill" href='<%# ResolveUrl("~/Pages/CourseDetail.aspx?id=" + Eval("CourseID")) %>'>
                                    <i class="bi bi-eye me-1"></i>View Details
                                </a>
                                <span class="badge bg-success d-flex align-items-center"><%# Eval("LessonCount") %> lessons</span>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Empty State -->
        <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
            <div class="empty-state">
                <i class="bi bi-search"></i>
                <h5>No courses found</h5>
                <p>Try adjusting your search or browse all categories.</p>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
