<%@ Page Language="C#" MasterPageFile="~/Masterpages/Student.master" AutoEventWireup="true" CodeBehind="Quizzes.aspx.cs" Inherits="CTEVT_LMS.Web.StudentQuizzes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>Quizzes</h2>
        <p>Test your knowledge on enrolled courses</p>
    </div>

    <div class="content-card">
        <div class="card-body-custom p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvQuizzes" runat="server" CssClass="table table-lms mb-0"
                    AutoGenerateColumns="false" EmptyDataText="No quizzes available.">
                    <Columns>
                        <asp:BoundField DataField="Title" HeaderText="Quiz" />
                        <asp:BoundField DataField="CourseName" HeaderText="Course" />
                        <asp:BoundField DataField="QuestionCount" HeaderText="Questions" />
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <%# GetQuizStatus((int)Eval("QuizID")) %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <a href='<%# GetQuizAction((int)Eval("QuizID"), (int)Eval("QuestionCount")) %>'
                                   class='btn btn-sm <%# HasAttempted((int)Eval("QuizID")) ? "btn-outline-primary" : "btn-primary" %>'
                                   <%# (int)Eval("QuestionCount") == 0 ? "disabled" : "" %>>
                                    <i class='bi <%# HasAttempted((int)Eval("QuizID")) ? "bi-eye" : "bi-play" %> me-1'></i>
                                    <%# HasAttempted((int)Eval("QuizID")) ? "View Score" : "Take Quiz" %>
                                </a>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataRowStyle CssClass="text-center p-4 text-muted" />
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
