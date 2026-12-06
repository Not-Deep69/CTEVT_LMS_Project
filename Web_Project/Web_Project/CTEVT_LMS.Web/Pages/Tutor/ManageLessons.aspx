<%@ Page Language="C#" MasterPageFile="~/Masterpages/Tutor.master" AutoEventWireup="true" CodeBehind="ManageLessons.aspx.cs" Inherits="CTEVT_LMS.Web.TutorManageLessons" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>Manage Lessons — <asp:Label ID="lblCourseName" runat="server" /></h2>
        <p>Add and manage lessons and resources</p>
    </div>
    <asp:Label ID="lblMessage" runat="server" Visible="false" />

    <div class="row g-4">
        <!-- Existing Lessons -->
        <div class="col-lg-7">
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-journal-text me-2"></i>Lessons</h5></div>
                <div class="card-body-custom p-0">
                    <asp:Repeater ID="rptLessons" runat="server" OnItemCommand="rptLessons_ItemCommand">
                        <ItemTemplate>
                            <div class="d-flex align-items-start p-3 border-bottom">
                                <span class="badge bg-primary me-3 mt-1" style="min-width:28px;"><%# Container.ItemIndex+1 %></span>
                                <div class="flex-fill">
                                    <h6 class="mb-1"><%# Eval("Title") %></h6>
                                    <small class="text-muted"><%# Eval("Content") != null && Eval("Content").ToString().Length > 80 ? Eval("Content").ToString().Substring(0,80) + "..." : Eval("Content") %></small>
                                    <%# !string.IsNullOrEmpty(Eval("VideoURL")?.ToString()) ? "<br/><span class='badge bg-info text-dark mt-1'><i class='bi bi-play-circle me-1'></i>Video</span>" : "" %>
                                </div>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteLesson" CommandArgument='<%# Eval("LessonID") %>' CssClass="btn btn-sm btn-outline-danger ms-2" CausesValidation="false" OnClientClick="return confirm('Delete this lesson?');">
                                    <i class="bi bi-trash"></i>
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:Panel ID="pnlNoLessons" runat="server" Visible="false">
                        <div class="p-4 text-center text-muted">No lessons yet. Add one using the form.</div>
                    </asp:Panel>
                </div>
            </div>

            <!-- Upload Resource -->
            <div class="content-card mt-4">
                <div class="card-header-custom"><h5><i class="bi bi-paperclip me-2"></i>Upload Resource</h5></div>
                <div class="card-body-custom">
                    <div class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label fw-medium">For Lesson</label>
                            <asp:DropDownList ID="ddlLesson" runat="server" CssClass="form-select" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-medium">Resource Title</label>
                            <asp:TextBox ID="txtResourceTitle" runat="server" CssClass="form-control" placeholder="e.g. Lecture Notes" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-medium">File</label>
                            <asp:FileUpload ID="fuResource" runat="server" CssClass="form-control" />
                        </div>
                    </div>
                    <asp:Button ID="btnUploadResource" runat="server" Text="Upload Resource" CssClass="btn btn-primary mt-3" OnClick="btnUploadResource_Click" CausesValidation="false" />
                </div>
            </div>
        </div>

        <!-- Add Lesson Form -->
        <div class="col-lg-5">
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-plus-circle me-2"></i>Add Lesson</h5></div>
                <div class="card-body-custom">
                    <div class="mb-3">
                        <label class="form-label fw-medium">Lesson Title</label>
                        <asp:TextBox ID="txtLessonTitle" runat="server" CssClass="form-control" MaxLength="200" />
                        <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtLessonTitle" ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-medium">Content</label>
                        <asp:TextBox ID="txtContent" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="6" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-medium">Video URL <small class="text-muted">(optional)</small></label>
                        <asp:TextBox ID="txtVideoURL" runat="server" CssClass="form-control" placeholder="https://youtube.com/..." />
                    </div>
                    <asp:Button ID="btnAddLesson" runat="server" Text="Add Lesson" CssClass="btn btn-primary w-100" OnClick="btnAddLesson_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
