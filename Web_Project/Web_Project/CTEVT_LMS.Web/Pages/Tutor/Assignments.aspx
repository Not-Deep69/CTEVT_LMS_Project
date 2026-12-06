<%@ Page Language="C#" MasterPageFile="~/Masterpages/Tutor.master" AutoEventWireup="true" CodeBehind="Assignments.aspx.cs" Inherits="CTEVT_LMS.Web.TutorAssignments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header"><h2>Assignments — <asp:Label ID="lblCourseName" runat="server" /></h2><p>Create assignments and grade submissions</p></div>
    <asp:Label ID="lblMessage" runat="server" Visible="false" />

    <div class="row g-4">
        <div class="col-lg-7">
            <!-- Existing Assignments -->
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-file-earmark-text me-2"></i>Assignments</h5></div>
                <div class="card-body-custom p-0">
                    <asp:GridView ID="gvAssignments" runat="server" CssClass="table table-lms mb-0" AutoGenerateColumns="false" EmptyDataText="No assignments yet." OnRowCommand="gvAssignments_RowCommand" DataKeyNames="AssignmentID">
                        <Columns>
                            <asp:BoundField DataField="Title" HeaderText="Title" />
                            <asp:BoundField DataField="Deadline" HeaderText="Deadline" DataFormatString="{0:MMM dd, yyyy}" />
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:LinkButton runat="server" CommandName="ViewSubs" CommandArgument='<%# Eval("AssignmentID") %>' CssClass="btn btn-sm btn-outline-primary" CausesValidation="false"><i class="bi bi-eye me-1"></i>Submissions</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

            <!-- Submissions Grading -->
            <asp:Panel ID="pnlSubmissions" runat="server" Visible="false" CssClass="content-card mt-4">
                <div class="card-header-custom"><h5><i class="bi bi-people me-2"></i>Submissions for: <asp:Label ID="lblAssignmentTitle" runat="server" /></h5></div>
                <div class="card-body-custom p-0">
                    <asp:GridView ID="gvSubmissions" runat="server" CssClass="table table-lms mb-0" AutoGenerateColumns="false" EmptyDataText="No submissions." OnRowCommand="gvSubmissions_RowCommand" DataKeyNames="SubmissionID">
                        <Columns>
                            <asp:BoundField DataField="StudentName" HeaderText="Student" />
                            <asp:BoundField DataField="SubmittedDate" HeaderText="Submitted" DataFormatString="{0:MMM dd}" />
                            <asp:TemplateField HeaderText="File">
                                <ItemTemplate>
                                    <a href='<%# ResolveUrl(Eval("FilePath").ToString()) %>' target="_blank" class="btn btn-sm btn-outline-primary"><i class="bi bi-download"></i></a>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Marks">
                                <ItemTemplate><%# Eval("Marks") != null ? ((decimal)Eval("Marks")).ToString("F1") : "—" %></ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Grade">
                                <ItemTemplate>
                                    <asp:LinkButton runat="server" CommandName="Grade" CommandArgument='<%# Eval("SubmissionID") %>' CssClass="btn btn-sm btn-primary" CausesValidation="false"><i class="bi bi-pencil"></i></asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </asp:Panel>

            <!-- Grade Form -->
            <asp:Panel ID="pnlGrade" runat="server" Visible="false" CssClass="content-card mt-4">
                <div class="card-header-custom"><h5><i class="bi bi-star me-2"></i>Grade Submission</h5></div>
                <div class="card-body-custom">
                    <asp:HiddenField ID="hdnSubmissionID" runat="server" />
                    <div class="row g-3">
                        <div class="col-md-4"><label class="form-label fw-medium">Marks (0-100)</label>
                            <asp:TextBox ID="txtMarks" runat="server" CssClass="form-control" TextMode="Number" /></div>
                        <div class="col-md-8"><label class="form-label fw-medium">Feedback</label>
                            <asp:TextBox ID="txtFeedback" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" /></div>
                    </div>
                    <asp:Button ID="btnSaveGrade" runat="server" Text="Save Grade" CssClass="btn btn-primary mt-3" OnClick="btnSaveGrade_Click" CausesValidation="false" />
                </div>
            </asp:Panel>
        </div>

        <!-- Create Assignment -->
        <div class="col-lg-5">
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-plus-circle me-2"></i>New Assignment</h5></div>
                <div class="card-body-custom">
                    <div class="mb-3"><label class="form-label fw-medium">Title</label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" MaxLength="200" />
                        <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" /></div>
                    <div class="mb-3"><label class="form-label fw-medium">Description</label>
                        <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" /></div>
                    <div class="mb-3"><label class="form-label fw-medium">Deadline</label>
                        <asp:TextBox ID="txtDeadline" runat="server" CssClass="form-control" TextMode="Date" /></div>
                    <asp:Button ID="btnCreateAssignment" runat="server" Text="Create Assignment" CssClass="btn btn-primary w-100" OnClick="btnCreateAssignment_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
