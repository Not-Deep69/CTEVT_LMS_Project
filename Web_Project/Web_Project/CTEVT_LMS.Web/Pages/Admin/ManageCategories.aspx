<%@ Page Language="C#" MasterPageFile="~/Masterpages/Admin.master" AutoEventWireup="true" CodeBehind="ManageCategories.aspx.cs" Inherits="CTEVT_LMS.Web.AdminManageCategories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header"><h2>Manage Categories</h2><p>Add and manage course categories</p></div>
    <asp:Label ID="lblMessage" runat="server" Visible="false" />

    <div class="row g-4">
        <div class="col-lg-5">
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-plus-circle me-2"></i>Add Category</h5></div>
                <div class="card-body-custom">
                    <div class="mb-3"><label class="form-label fw-medium">Category Name</label>
                        <asp:TextBox ID="txtCategory" runat="server" CssClass="form-control" MaxLength="100" placeholder="e.g. Web Development" />
                        <asp:RequiredFieldValidator ID="rfvCat" runat="server" ControlToValidate="txtCategory" ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" /></div>
                    <asp:Button ID="btnAdd" runat="server" Text="Add Category" CssClass="btn btn-primary w-100" OnClick="btnAdd_Click" />
                </div>
            </div>
        </div>
        <div class="col-lg-7">
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-tags me-2"></i>Categories</h5></div>
                <div class="card-body-custom p-0">
                    <asp:GridView ID="gvCategories" runat="server" CssClass="table table-lms mb-0" AutoGenerateColumns="false" EmptyDataText="No categories." OnRowCommand="gvCategories_RowCommand" DataKeyNames="CategoryID">
                        <Columns>
                            <asp:BoundField DataField="CategoryID" HeaderText="ID" />
                            <asp:BoundField DataField="CategoryName" HeaderText="Name" />
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:LinkButton runat="server" CommandName="DeleteCat" CommandArgument='<%# Eval("CategoryID") %>' CssClass="btn btn-sm btn-outline-danger" CausesValidation="false" OnClientClick="return confirm('Delete this category?');"><i class="bi bi-trash"></i></asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
