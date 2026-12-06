<%@ Page Language="C#" MasterPageFile="~/Masterpages/Admin.master" AutoEventWireup="true" CodeBehind="ManageCourses.aspx.cs" Inherits="CTEVT_LMS.Web.AdminManageCourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header"><h2>Manage Courses</h2><p>Oversee all courses on the platform</p></div>
    <asp:Label ID="lblMessage" runat="server" Visible="false" />
    <div class="content-card">
        <div class="card-body-custom p-0"><div class="table-responsive">
            <asp:GridView ID="gvCourses" runat="server" CssClass="table table-lms mb-0" AutoGenerateColumns="false" EmptyDataText="No courses." OnRowCommand="gvCourses_RowCommand" DataKeyNames="CourseID">
                <Columns>
                    <asp:BoundField DataField="CourseID" HeaderText="ID" />
                    <asp:BoundField DataField="Title" HeaderText="Course" />
                    <asp:BoundField DataField="TutorName" HeaderText="Tutor" />
                    <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                    <asp:BoundField DataField="EnrollmentCount" HeaderText="Students" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate><span class='badge <%# Eval("Status").ToString() == "Active" ? "bg-success" : "bg-danger" %>'><%# Eval("Status") %></span></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton runat="server" CommandName='<%# Eval("Status").ToString() == "Active" ? "Disable" : "Enable" %>' CommandArgument='<%# Eval("CourseID") %>' CssClass='btn btn-sm <%# Eval("Status").ToString() == "Active" ? "btn-outline-danger" : "btn-outline-success" %>' CausesValidation="false">
                                <i class='bi <%# Eval("Status").ToString() == "Active" ? "bi-x-circle" : "bi-check-circle" %>'></i>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div></div>
    </div>
</asp:Content>
