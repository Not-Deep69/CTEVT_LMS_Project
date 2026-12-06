<%@ Page Language="C#" MasterPageFile="~/Masterpages/Student.master" AutoEventWireup="true" CodeBehind="Assignments.aspx.cs" Inherits="CTEVT_LMS.Web.StudentAssignments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>Assignments</h2>
        <p>View and submit assignments for your courses</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" Visible="false" />

    <div class="content-card">
        <div class="card-body-custom p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvAssignments" runat="server" CssClass="table table-lms mb-0"
                    AutoGenerateColumns="false" EmptyDataText="No assignments available."
                    OnRowCommand="gvAssignments_RowCommand" DataKeyNames="AssignmentID">
                    <Columns>
                        <asp:BoundField DataField="Title" HeaderText="Assignment" />
                        <asp:BoundField DataField="CourseName" HeaderText="Course" />
                        <asp:BoundField DataField="Deadline" HeaderText="Deadline" DataFormatString="{0:MMM dd, yyyy}" />
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <%# GetSubmissionStatus((int)Eval("AssignmentID")) %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnSubmit" runat="server" CommandName="SubmitFile"
                                    CommandArgument='<%# Eval("AssignmentID") %>' CssClass="btn btn-sm btn-primary"
                                    Visible='<%# CanSubmit((int)Eval("AssignmentID")) %>'>
                                    <i class="bi bi-upload me-1"></i>Submit
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnViewFeedback" runat="server" CommandName="ViewFeedback"
                                    CommandArgument='<%# Eval("AssignmentID") %>' CssClass="btn btn-sm btn-outline-primary"
                                    Visible='<%# HasSubmission((int)Eval("AssignmentID")) %>'>
                                    <i class="bi bi-eye me-1"></i>View
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataRowStyle CssClass="text-center p-4 text-muted" />
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- Upload Modal Panel -->
    <asp:Panel ID="pnlUpload" runat="server" Visible="false" CssClass="content-card mt-4">
        <div class="card-header-custom">
            <h5><i class="bi bi-upload me-2"></i>Submit Assignment: <asp:Label ID="lblAssignmentTitle" runat="server" /></h5>
        </div>
        <div class="card-body-custom">
            <asp:HiddenField ID="hdnAssignmentID" runat="server" />
            <div class="mb-3">
                <label class="form-label fw-medium">Upload File</label>
                <asp:FileUpload ID="fuSubmission" runat="server" CssClass="form-control" />
                <small class="text-muted">Allowed: .pdf, .docx, .pptx, .zip, .c (max 10MB)</small>
            </div>
            <asp:Button ID="btnUpload" runat="server" Text="Submit" CssClass="btn btn-primary" OnClick="btnUpload_Click" />
            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary ms-2" OnClick="btnCancel_Click" CausesValidation="false" />
        </div>
    </asp:Panel>

    <!-- Feedback Panel -->
    <asp:Panel ID="pnlFeedback" runat="server" Visible="false" CssClass="content-card mt-4">
        <div class="card-header-custom"><h5><i class="bi bi-chat-left-text me-2"></i>Submission Details</h5></div>
        <div class="card-body-custom">
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="text-muted small">Submitted</label>
                    <div><asp:Label ID="lblSubmittedDate" runat="server" CssClass="fw-medium" /></div>
                </div>
                <div class="col-md-6 mb-3">
                    <label class="text-muted small">Marks</label>
                    <div><asp:Label ID="lblMarks" runat="server" CssClass="fw-medium" /></div>
                </div>
            </div>
            <div class="mb-3">
                <label class="text-muted small">Feedback</label>
                <div class="border rounded p-2"><asp:Label ID="lblFeedback" runat="server" /></div>
            </div>
        </div>
    </asp:Panel>
</asp:Content>
