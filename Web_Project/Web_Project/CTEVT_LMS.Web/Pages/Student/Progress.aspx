<%@ Page Language="C#" MasterPageFile="~/Masterpages/Student.master" AutoEventWireup="true" CodeBehind="Progress.aspx.cs" Inherits="CTEVT_LMS.Web.StudentProgress" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>My Progress</h2>
        <p>Track your quiz scores and assignment grades</p>
    </div>

    <div class="row g-4">
        <!-- Quiz Scores -->
        <div class="col-lg-6">
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-question-circle me-2"></i>Quiz Scores</h5></div>
                <div class="card-body-custom p-0">
                    <div class="table-responsive">
                        <asp:GridView ID="gvQuizScores" runat="server" CssClass="table table-lms mb-0"
                            AutoGenerateColumns="false" EmptyDataText="No quiz attempts yet.">
                            <Columns>
                                <asp:BoundField DataField="QuizTitle" HeaderText="Quiz" />
                                <asp:TemplateField HeaderText="Score">
                                    <ItemTemplate>
                                        <span class='badge <%# (decimal)Eval("Score") >= 50 ? "bg-success" : "bg-danger" %>'>
                                            <%# Eval("Score", "{0:F1}") %>%
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="AttemptDate" HeaderText="Date" DataFormatString="{0:MMM dd}" />
                            </Columns>
                            <EmptyDataRowStyle CssClass="text-center p-4 text-muted" />
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>

        <!-- Assignment Grades -->
        <div class="col-lg-6">
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-file-earmark-text me-2"></i>Assignment Grades</h5></div>
                <div class="card-body-custom p-0">
                    <div class="table-responsive">
                        <asp:GridView ID="gvAssignments" runat="server" CssClass="table table-lms mb-0"
                            AutoGenerateColumns="false" EmptyDataText="No submissions yet.">
                            <Columns>
                                <asp:BoundField DataField="AssignmentTitle" HeaderText="Assignment" />
                                <asp:TemplateField HeaderText="Marks">
                                    <ItemTemplate>
                                        <%# Eval("Marks") != DBNull.Value && Eval("Marks") != null ?
                                            "<span class='badge " + ((decimal)Eval("Marks") >= 50 ? "bg-success" : "bg-danger") + "'>" + ((decimal)Eval("Marks")).ToString("F1") + "</span>" :
                                            "<span class='badge bg-secondary'>Pending</span>" %>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="SubmittedDate" HeaderText="Submitted" DataFormatString="{0:MMM dd}" />
                            </Columns>
                            <EmptyDataRowStyle CssClass="text-center p-4 text-muted" />
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
