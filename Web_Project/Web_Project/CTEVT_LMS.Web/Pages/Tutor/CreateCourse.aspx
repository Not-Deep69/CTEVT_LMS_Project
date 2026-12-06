<%@ Page Language="C#" MasterPageFile="~/Masterpages/Tutor.master" AutoEventWireup="true" CodeBehind="CreateCourse.aspx.cs" Inherits="CTEVT_LMS.Web.TutorCreateCourse" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header"><h2>Create Course</h2><p>Add a new course to the platform</p></div>
    <asp:Label ID="lblMessage" runat="server" Visible="false" />

    <div class="row"><div class="col-lg-8">
        <div class="content-card">
            <div class="card-body-custom">
                <div class="mb-3">
                    <label class="form-label fw-medium">Course Title</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" MaxLength="200" placeholder="Enter course title" />
                    <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" ErrorMessage="Title is required" CssClass="text-danger small" Display="Dynamic" />
                </div>
                <div class="mb-3">
                    <label class="form-label fw-medium">Category</label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select" AppendDataBoundItems="true">
                        <asp:ListItem Value="0" Text=" Select Category " />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvCat" runat="server" ControlToValidate="ddlCategory" InitialValue="0" ErrorMessage="Select a category" CssClass="text-danger small" Display="Dynamic" />
                </div>
                <div class="mb-3">
                    <label class="form-label fw-medium">Description</label>
                    <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" placeholder="Describe your course..." />
                </div>
                <asp:Button ID="btnCreate" runat="server" Text="Create Course" CssClass="btn btn-primary" OnClick="btnCreate_Click" />
                <a href="<%=ResolveUrl("~/Pages/Tutor/MyCourses.aspx")%>" class="btn btn-secondary ms-2">Cancel</a>
            </div>
        </div>
    </div></div>
</asp:Content>
