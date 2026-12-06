<%@ Page Language="C#" MasterPageFile="~/Masterpages/Student.master" AutoEventWireup="true" CodeBehind="TakeQuiz.aspx.cs" Inherits="CTEVT_LMS.Web.StudentTakeQuiz" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="pnlQuiz" runat="server">
        <div class="page-header">
            <h2><asp:Label ID="lblQuizTitle" runat="server" /></h2>
            <p><asp:Label ID="lblCourseName" runat="server" CssClass="text-muted" /></p>
        </div>

        <asp:Label ID="lblError" runat="server" Visible="false" CssClass="alert alert-danger d-block mb-3" />

        <asp:Repeater ID="rptQuestions" runat="server">
            <ItemTemplate>
                <div class="content-card mb-3">
                    <div class="card-body-custom">
                        <h6 class="mb-3">
                            <span class="badge bg-primary me-2">Q<%# Container.ItemIndex + 1 %></span>
                            <%# Eval("QuestionText") %>
                        </h6>
                        <asp:RadioButtonList ID="rblOptions" runat="server"
                            DataSource='<%# Eval("Options") %>'
                            DataTextField="OptionText" DataValueField="OptionID"
                            CssClass="list-unstyled" RepeatLayout="Flow">
                        </asp:RadioButtonList>
                        <asp:HiddenField ID="hdnQuestionID" runat="server" Value='<%# Eval("QuestionID") %>' />
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <div class="mt-4">
            <asp:Button ID="btnSubmit" runat="server" Text="Submit Quiz" CssClass="btn btn-primary btn-lg" OnClick="btnSubmit_Click" />
            <a href="<%=ResolveUrl("~/Pages/Student/Quizzes.aspx")%>" class="btn btn-secondary btn-lg ms-2">Cancel</a>
        </div>
    </asp:Panel>

    <!-- Result Panel -->
    <asp:Panel ID="pnlResult" runat="server" Visible="false">
        <div class="text-center py-5">
            <div style="font-size:5rem;color:var(--accent);"><i class="bi bi-check-circle-fill"></i></div>
            <h2 class="mt-3">Quiz Completed!</h2>
            <div class="display-4 fw-bold my-3" style="color:var(--primary);">
                <asp:Label ID="lblScore" runat="server" />
            </div>
            <p class="text-muted mb-4">Your score has been recorded.</p>
            <a href="<%=ResolveUrl("~/Pages/Student/Quizzes.aspx")%>" class="btn btn-primary"><i class="bi bi-arrow-left me-1"></i>Back to Quizzes</a>
            <a href="<%=ResolveUrl("~/Pages/Student/Progress.aspx")%>" class="btn btn-outline-primary ms-2"><i class="bi bi-graph-up me-1"></i>View Progress</a>
        </div>
    </asp:Panel>

    <asp:Panel ID="pnlNotFound" runat="server" Visible="false">
        <div class="empty-state">
            <i class="bi bi-exclamation-circle"></i>
            <h5>Quiz Not Available</h5>
            <p>This quiz doesn't exist, has no questions, or you've already attempted it.</p>
            <a href="<%=ResolveUrl("~/Pages/Student/Quizzes.aspx")%>" class="btn btn-primary">Back to Quizzes</a>
        </div>
    </asp:Panel>
</asp:Content>
