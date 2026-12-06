<%@ Page Language="C#" MasterPageFile="~/Masterpages/Student.master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="CTEVT_LMS.Web.StudentProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h2>My Profile</h2>
        <p>Manage your account settings</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" Visible="false" />

    <div class="row g-4">
        <!-- Profile Info -->
        <div class="col-lg-6">
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-person me-2"></i>Profile Information</h5></div>
                <div class="card-body-custom">
                    <div class="mb-3">
                        <label class="form-label fw-medium">Full Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="100" />
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                            ErrorMessage="Name is required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="profile" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-medium">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" MaxLength="256" />
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                            ErrorMessage="Email is required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="profile" />
                    </div>
                    <asp:Button ID="btnUpdate" runat="server" Text="Update Profile" CssClass="btn btn-primary" OnClick="btnUpdate_Click" ValidationGroup="profile" />
                </div>
            </div>
        </div>

        <!-- Change Password -->
        <div class="col-lg-6">
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-lock me-2"></i>Change Password</h5></div>
                <div class="card-body-custom">
                    <div class="mb-3">
                        <label class="form-label fw-medium">Current Password</label>
                        <asp:TextBox ID="txtOldPassword" runat="server" CssClass="form-control" TextMode="Password" />
                        <asp:RequiredFieldValidator ID="rfvOld" runat="server" ControlToValidate="txtOldPassword"
                            ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="password" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-medium">New Password</label>
                        <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password" />
                        <asp:RequiredFieldValidator ID="rfvNew" runat="server" ControlToValidate="txtNewPassword"
                            ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="password" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-medium">Confirm New Password</label>
                        <asp:TextBox ID="txtConfirm" runat="server" CssClass="form-control" TextMode="Password" />
                        <asp:CompareValidator ID="cvPasswords" runat="server" ControlToValidate="txtConfirm"
                            ControlToCompare="txtNewPassword" ErrorMessage="Passwords don't match"
                            CssClass="text-danger small" Display="Dynamic" ValidationGroup="password" />
                    </div>
                    <asp:Button ID="btnChangePassword" runat="server" Text="Change Password" CssClass="btn btn-primary" OnClick="btnChangePassword_Click" ValidationGroup="password" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
