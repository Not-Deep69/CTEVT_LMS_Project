<%@ Page Language="C#" MasterPageFile="~/Masterpages/Admin.master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="CTEVT_LMS.Web.AdminProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header"><h2>Admin Profile</h2><p>Manage your account</p></div>
    <asp:Label ID="lblMessage" runat="server" Visible="false" />
    <div class="row g-4">
        <div class="col-lg-6">
            <div class="content-card"><div class="card-header-custom"><h5><i class="bi bi-person me-2"></i>Profile</h5></div><div class="card-body-custom">
                <div class="mb-3"><label class="form-label fw-medium">Full Name</label><asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="100" /><asp:RequiredFieldValidator ID="rfvN" runat="server" ControlToValidate="txtName" ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="p" /></div>
                <div class="mb-3"><label class="form-label fw-medium">Email</label><asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" /><asp:RequiredFieldValidator ID="rfvE" runat="server" ControlToValidate="txtEmail" ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="p" /></div>
                <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn btn-primary" OnClick="btnUpdate_Click" ValidationGroup="p" />
            </div></div>
        </div>
        <div class="col-lg-6">
            <div class="content-card"><div class="card-header-custom"><h5><i class="bi bi-lock me-2"></i>Change Password</h5></div><div class="card-body-custom">
                <div class="mb-3"><label class="form-label fw-medium">Current Password</label><asp:TextBox ID="txtOld" runat="server" CssClass="form-control" TextMode="Password" /></div>
                <div class="mb-3"><label class="form-label fw-medium">New Password</label><asp:TextBox ID="txtNew" runat="server" CssClass="form-control" TextMode="Password" /></div>
                <div class="mb-3"><label class="form-label fw-medium">Confirm</label><asp:TextBox ID="txtConfirm" runat="server" CssClass="form-control" TextMode="Password" /><asp:CompareValidator ID="cv" runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtNew" ErrorMessage="Mismatch" CssClass="text-danger small" Display="Dynamic" ValidationGroup="pw" /></div>
                <asp:Button ID="btnChangePw" runat="server" Text="Change Password" CssClass="btn btn-primary" OnClick="btnChangePw_Click" ValidationGroup="pw" />
            </div></div>
        </div>
    </div>
</asp:Content>
