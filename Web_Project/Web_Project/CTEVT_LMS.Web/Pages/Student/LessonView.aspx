<%@ Page Language="C#" MasterPageFile="~/Masterpages/Student.master" AutoEventWireup="true" CodeBehind="LessonView.aspx.cs" Inherits="CTEVT_LMS.Web.StudentLessonView" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="pnlLesson" runat="server">
        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-3">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="<%=ResolveUrl("~/Pages/Student/MyCourses.aspx")%>">My Courses</a></li>
                <li class="breadcrumb-item"><asp:Label ID="lblCourseName" runat="server" /></li>
                <li class="breadcrumb-item active"><asp:Label ID="lblLessonTitle" runat="server" /></li>
            </ol>
        </nav>

        <div class="row g-4">
            <!-- Lesson Sidebar -->
            <div class="col-lg-3">
                <div class="content-card">
                    <div class="card-header-custom"><h5>Lessons</h5></div>
                    <div class="card-body-custom p-0">
                        <asp:Repeater ID="rptLessonList" runat="server">
                            <ItemTemplate>
                                <a href='<%# ResolveUrl("~/Pages/Student/LessonView.aspx?courseId=" + Eval("CourseID") + "&lessonId=" + Eval("LessonID")) %>'
                                   class='d-block p-3 border-bottom <%# Eval("LessonID").ToString() == Request.QueryString["lessonId"] ? "bg-primary text-white" : "" %>'
                                   style="font-size:0.9rem;">
                                    <i class="bi bi-journal-text me-1"></i> <%# Eval("Title") %>
                                </a>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>

            <!-- Lesson Content -->
            <div class="col-lg-9">
                <div class="content-card mb-4">
                    <div class="card-header-custom">
                        <h5><asp:Label ID="lblTitle" runat="server" /></h5>
                    </div>
                    <div class="card-body-custom">
                        <!-- Video -->
                        <asp:Panel ID="pnlVideo" runat="server" Visible="false" CssClass="mb-4">
                            <div class="ratio ratio-16x9">
                                <iframe id="iframeVideo" runat="server" allowfullscreen></iframe>
                            </div>
                        </asp:Panel>

                        <!-- Content -->
                        <div class="mb-4" style="line-height:1.8;">
                            <asp:Literal ID="litContent" runat="server" />
                        </div>
                    </div>
                </div>

                <!-- Resources -->
                <div class="content-card">
                    <div class="card-header-custom">
                        <h5><i class="bi bi-paperclip me-2"></i>Resources</h5>
                    </div>
                    <div class="card-body-custom p-0">
                        <asp:Repeater ID="rptResources" runat="server">
                            <ItemTemplate>
                                <div class="d-flex align-items-center p-3 border-bottom">
                                    <i class="bi bi-file-earmark me-3 fs-4 text-primary"></i>
                                    <div class="flex-fill">
                                        <span class="fw-medium"><%# Eval("Title") %></span>
                                    </div>
                                    <a href='<%# ResolveUrl(Eval("FilePath").ToString()) %>' class="btn btn-sm btn-outline-primary" target="_blank">
                                        <i class="bi bi-download me-1"></i>Download
                                    </a>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                        <asp:Panel ID="pnlNoResources" runat="server" Visible="false">
                            <div class="p-3 text-muted text-center"><small>No resources for this lesson.</small></div>
                        </asp:Panel>
                    </div>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- Select Lesson Prompt -->
    <asp:Panel ID="pnlSelectLesson" runat="server" Visible="false">
        <div class="page-header"><h2><asp:Label ID="lblCourseTitle2" runat="server" /></h2></div>
        <div class="row g-4">
            <asp:Repeater ID="rptAllLessons" runat="server">
                <ItemTemplate>
                    <div class="col-md-6 col-lg-4">
                        <div class="content-card">
                            <div class="card-body-custom">
                                <h6><%# Container.ItemIndex + 1 %>. <%# Eval("Title") %></h6>
                                <p class="text-muted small"><%# Eval("Content") != null && Eval("Content").ToString().Length > 100 ? Eval("Content").ToString().Substring(0,100) + "..." : Eval("Content") %></p>
                                <a href='<%# ResolveUrl("~/Pages/Student/LessonView.aspx?courseId=" + Eval("CourseID") + "&lessonId=" + Eval("LessonID")) %>' class="btn btn-primary btn-sm w-100">
                                    <i class="bi bi-play me-1"></i>Start Lesson
                                </a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </asp:Panel>
    <asp:Panel ID="pnlError" runat="server" Visible="false">
        <div class="empty-state">
            <i class="bi bi-exclamation-circle"></i>
            <h5>Access Denied</h5>
            <p>You must be enrolled in this course to view lessons.</p>
            <a href="<%=ResolveUrl("~/Pages/Student/MyCourses.aspx")%>" class="btn btn-primary">My Courses</a>
        </div>
    </asp:Panel>
</asp:Content>
