<%@ Page Language="C#" MasterPageFile="~/Masterpages/Tutor.master" AutoEventWireup="true" CodeBehind="ManageQuizzes.aspx.cs" Inherits="CTEVT_LMS.Web.TutorManageQuizzes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header"><h2>Quizzes — <asp:Label ID="lblCourseName" runat="server" /></h2><p>Create quizzes and add questions</p></div>
    <asp:Label ID="lblMessage" runat="server" Visible="false" />

    <div class="row g-4">
        <div class="col-lg-7">
            <!-- Existing Quizzes -->
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-question-circle me-2"></i>Quizzes</h5></div>
                <div class="card-body-custom p-0">
                    <asp:Repeater ID="rptQuizzes" runat="server" OnItemCommand="rptQuizzes_ItemCommand">
                        <ItemTemplate>
                            <div class="d-flex align-items-center p-3 border-bottom">
                                <div class="flex-fill">
                                    <h6 class="mb-0"><%# Eval("Title") %></h6>
                                    <small class="text-muted"><%# Eval("QuestionCount") %> questions</small>
                                </div>
                                <asp:LinkButton runat="server" CommandName="ManageQ" CommandArgument='<%# Eval("QuizID") %>' CssClass="btn btn-sm btn-outline-primary me-2" CausesValidation="false"><i class="bi bi-list-check me-1"></i>Questions</asp:LinkButton>
                                <asp:LinkButton runat="server" CommandName="DeleteQuiz" CommandArgument='<%# Eval("QuizID") %>' CssClass="btn btn-sm btn-outline-danger" CausesValidation="false" OnClientClick="return confirm('Delete this quiz and all its questions?');"><i class="bi bi-trash"></i></asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:Panel ID="pnlNoQuizzes" runat="server" Visible="false">
                        <div class="p-4 text-center text-muted">No quizzes yet.</div>
                    </asp:Panel>
                </div>
            </div>

            <!-- Questions Panel -->
            <asp:Panel ID="pnlQuestions" runat="server" Visible="false" CssClass="content-card mt-4">
                <div class="card-header-custom"><h5><i class="bi bi-list-check me-2"></i>Questions for: <asp:Label ID="lblQuizTitle" runat="server" /></h5></div>
                <div class="card-body-custom p-0">
                    <asp:Repeater ID="rptQuestions" runat="server">
                        <ItemTemplate>
                            <div class="p-3 border-bottom">
                                <h6 class="mb-2"><span class="badge bg-primary me-1">Q<%# Container.ItemIndex+1 %></span> <%# Eval("QuestionText") %></h6>
                                <asp:Repeater ID="rptOptions" runat="server" DataSource='<%# Eval("Options") %>'>
                                    <ItemTemplate>
                                        <div class="ms-4 mb-1">
                                            <i class='bi <%# (bool)Eval("IsCorrect") ? "bi-check-circle-fill text-success" : "bi-circle text-muted" %> me-1'></i>
                                            <%# Eval("OptionText") %>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </asp:Panel>
        </div>

        <!-- Create Quiz / Add Question -->
        <div class="col-lg-5">
            <div class="content-card mb-4">
                <div class="card-header-custom"><h5><i class="bi bi-plus-circle me-2"></i>New Quiz</h5></div>
                <div class="card-body-custom">
                    <div class="mb-3"><label class="form-label fw-medium">Quiz Title</label>
                        <asp:TextBox ID="txtQuizTitle" runat="server" CssClass="form-control" MaxLength="200" />
                        <asp:RequiredFieldValidator ID="rfvQuiz" runat="server" ControlToValidate="txtQuizTitle" ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="quiz" /></div>
                    <asp:Button ID="btnCreateQuiz" runat="server" Text="Create Quiz" CssClass="btn btn-primary w-100" OnClick="btnCreateQuiz_Click" ValidationGroup="quiz" />
                </div>
            </div>

            <!-- Add Question -->
            <asp:Panel ID="pnlAddQuestion" runat="server" Visible="false">
                <div class="content-card">
                    <div class="card-header-custom"><h5><i class="bi bi-patch-question me-2"></i>Add Question</h5></div>
                    <div class="card-body-custom">
                        <asp:HiddenField ID="hdnQuizID" runat="server" />
                        <div class="mb-3"><label class="form-label fw-medium">Question Text</label>
                            <asp:TextBox ID="txtQuestion" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" /></div>
                        <div class="mb-2"><label class="form-label fw-medium">Options <small class="text-muted">(mark correct answer)</small></label></div>
                        <div class="mb-2 d-flex gap-2 align-items-center">
                            <asp:RadioButton ID="rbCorrect1" runat="server" GroupName="correct" Checked="true" />
                            <asp:TextBox ID="txtOpt1" runat="server" CssClass="form-control form-control-sm" placeholder="Option A" /></div>
                        <div class="mb-2 d-flex gap-2 align-items-center">
                            <asp:RadioButton ID="rbCorrect2" runat="server" GroupName="correct" />
                            <asp:TextBox ID="txtOpt2" runat="server" CssClass="form-control form-control-sm" placeholder="Option B" /></div>
                        <div class="mb-2 d-flex gap-2 align-items-center">
                            <asp:RadioButton ID="rbCorrect3" runat="server" GroupName="correct" />
                            <asp:TextBox ID="txtOpt3" runat="server" CssClass="form-control form-control-sm" placeholder="Option C" /></div>
                        <div class="mb-3 d-flex gap-2 align-items-center">
                            <asp:RadioButton ID="rbCorrect4" runat="server" GroupName="correct" />
                            <asp:TextBox ID="txtOpt4" runat="server" CssClass="form-control form-control-sm" placeholder="Option D" /></div>
                        <asp:Button ID="btnAddQuestion" runat="server" Text="Add Question" CssClass="btn btn-primary w-100" OnClick="btnAddQuestion_Click" CausesValidation="false" />
                    </div>
                </div>
            </asp:Panel>
        </div>
    </div>
</asp:Content>
