<%@ Page Language="C#" MasterPageFile="~/Masterpages/Site.master" AutoEventWireup="true" CodeBehind="CourseDetail.aspx.cs" Inherits="CTEVT_LMS.Web.CourseDetailPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <title>Course Details_CTEVT LMS</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5 fade-in-up">
        <!-- Course Header -->
        <asp:Panel ID="pnlCourse" runat="server">
            <div class="row mb-4">
                <div class="col-lg-8">
                    <nav aria-label="breadcrumb">
                        <ol class="breadcrumb">
                            <li class="breadcrumb-item">
                                <asp:HyperLink runat="server" NavigateUrl="~/Default.aspx">Home</asp:HyperLink>
                            </li>
                            <li class="breadcrumb-item">
                                <asp:HyperLink runat="server" NavigateUrl="~/Pages/BrowseCourses.aspx">Courses</asp:HyperLink>
                            </li>
                            <li class="breadcrumb-item active"><asp:Label ID="lblBreadcrumb" runat="server" /></li>
                        </ol>
                    </nav>
                    <h2 class="mb-2"><asp:Label ID="lblTitle" runat="server" /></h2>
                    <div class="d-flex gap-3 mb-3 flex-wrap">
                        <span class="badge bg-primary"><i class="bi bi-folder me-1"></i><asp:Label ID="lblCategory" runat="server" /></span>
                        <span class="text-muted"><i class="bi bi-person me-1"></i>By <asp:Label ID="lblTutor" runat="server" CssClass="fw-medium" /></span>
                        <span class="text-muted"><i class="bi bi-people me-1"></i><asp:Label ID="lblEnrolled" runat="server" /> enrolled</span>
                        <span class="text-muted"><i class="bi bi-journal me-1"></i><asp:Label ID="lblLessonCount" runat="server" /> lessons</span>
                    </div>
                    <p class="text-secondary"><asp:Label ID="lblDescription" runat="server" /></p>
                </div>
                <div class="col-lg-4">
                    <div class="content-card">
                        <div class="card-body-custom text-center">
                            <div style="font-size: 4rem; color: var(--primary); margin-bottom: 1rem;">
                                <i class="bi bi-play-circle"></i>
                            </div>
                            <asp:Panel ID="pnlEnrollBtn" runat="server">
                                <asp:Button ID="btnEnroll" runat="server" Text="Enroll Now — Free" CssClass="btn btn-primary btn-lg w-100 mb-2" OnClick="btnEnroll_Click" CausesValidation="false" />
                                <small class="text-muted">Start learning today</small>
                            </asp:Panel>
                            <asp:Panel ID="pnlAlreadyEnrolled" runat="server" Visible="false">
                                <div class="alert alert-success mb-2"><i class="bi bi-check-circle me-1"></i>You are enrolled!</div>
                                <asp:HyperLink ID="lnkGoToCourse" runat="server" CssClass="btn btn-outline-primary w-100">Go to My Courses</asp:HyperLink>
                            </asp:Panel>
                            <asp:Panel ID="pnlLoginPrompt" runat="server" Visible="false">
                                <asp:HyperLink ID="lnkLoginToEnroll" runat="server" NavigateUrl="~/Pages/Account/Login.aspx" CssClass="btn btn-primary btn-lg w-100 mb-2">Login to Enroll</asp:HyperLink>
                                <small class="text-muted">Create a free account to get started</small>
                            </asp:Panel>
                            <asp:Label ID="lblEnrollError" runat="server" CssClass="text-danger small d-block mt-2" Visible="false" />
                        </div>
                    </div>
                </div>
            </div>

            <!-- Lessons -->
            <div class="content-card mb-4">
                <div class="card-header-custom">
                    <h5><i class="bi bi-journal-text me-2"></i>Course Lessons</h5>
                </div>
                <div class="card-body-custom">
                    <asp:Repeater ID="rptLessons" runat="server">
                        <ItemTemplate>
                            <div class="d-flex align-items-start p-3 border-bottom">
                                <div class="me-3">
                                    <span class="badge bg-primary rounded-circle" style="width:32px;height:32px;line-height:32px;text-align:center;"><%# Container.ItemIndex + 1 %></span>
                                </div>
                                <div class="flex-fill">
                                    <h6 class="mb-1"><%# Eval("Title") %></h6>
                                    <p class="text-muted small mb-0"><%# Eval("Content") != null && Eval("Content").ToString().Length > 150 ? Eval("Content").ToString().Substring(0, 150) + "..." : Eval("Content") %></p>
                                    <%# Eval("VideoURL") != null && Eval("VideoURL").ToString() != "" ? "<span class='badge bg-info text-dark mt-1'><i class='bi bi-play-circle me-1'></i>Video</span>" : "" %>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:Panel ID="pnlNoLessons" runat="server" Visible="false">
                        <div class="empty-state py-4">
                            <i class="bi bi-journal-x"></i>
                            <p>No lessons have been added yet.</p>
                        </div>
                    </asp:Panel>
                </div>
            </div>
        </asp:Panel>

        <!-- Not Found -->
        <asp:Panel ID="pnlNotFound" runat="server" Visible="false">
            <div class="empty-state">
                <i class="bi bi-exclamation-circle"></i>
                <h5>Course Not Found</h5>
                <p>The course you're looking for doesn't exist or has been removed.</p>
                <asp:HyperLink runat="server" NavigateUrl="~/Pages/BrowseCourses.aspx" CssClass="btn btn-primary">Browse Courses</asp:HyperLink>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
