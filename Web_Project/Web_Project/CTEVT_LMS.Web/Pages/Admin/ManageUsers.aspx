<%@ Page Language="C#" MasterPageFile="~/Masterpages/Admin.master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="CTEVT_LMS.Web.AdminManageUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header"><h2>Manage Users</h2><p>View and manage all system users</p></div>
    <asp:Label ID="lblMessage" runat="server" Visible="false" />

    <div class="content-card">
        <div class="card-body-custom p-0">
            <div class="table-responsive">
                <asp:GridView ID="gvUsers" runat="server" CssClass="table table-lms mb-0" AutoGenerateColumns="false" EmptyDataText="No users found." OnRowCommand="gvUsers_RowCommand" DataKeyNames="UserID">
                    <Columns>
                        <asp:BoundField DataField="UserID" HeaderText="ID" />
                        <asp:BoundField DataField="Name" HeaderText="Name" />
                        <asp:BoundField DataField="Email" HeaderText="Email" />
                        <asp:BoundField DataField="RoleName" HeaderText="Role" />
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge <%# (bool)Eval("Status") ? "bg-success" : "bg-danger" %>'><%# (bool)Eval("Status") ? "Active" : "Inactive" %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton runat="server" CommandName='<%# (bool)Eval("Status") ? "Deactivate" : "Activate" %>' CommandArgument='<%# Eval("UserID") %>' CssClass='btn btn-sm <%# (bool)Eval("Status") ? "btn-outline-danger" : "btn-outline-success" %>' CausesValidation="false">
                                    <i class='bi <%# (bool)Eval("Status") ? "bi-x-circle" : "bi-check-circle" %>'></i>
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
