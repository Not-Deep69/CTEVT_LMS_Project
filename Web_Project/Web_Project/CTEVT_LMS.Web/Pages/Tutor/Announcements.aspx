<%@ Page Language="C#" MasterPageFile="~/Masterpages/Tutor.master" AutoEventWireup="true" CodeBehind="Announcements.aspx.cs" Inherits="CTEVT_LMS.Web.TutorAnnouncements" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header"><h2>Announcements</h2><p>Post announcements for all students</p></div>
    <asp:Label ID="lblMessage" runat="server" Visible="false" />

    <div class="row g-4">
        <div class="col-lg-5">
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-plus-circle me-2"></i>New Announcement</h5></div>
                <div class="card-body-custom">
                    <div class="mb-3"><label class="form-label fw-medium">Title</label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" MaxLength="200" />
                        <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" /></div>
                    <div class="mb-3"><label class="form-label fw-medium">Message</label>
                        <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" />
                        <asp:RequiredFieldValidator ID="rfvMsg" runat="server" ControlToValidate="txtMessage" ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" /></div>
                    <asp:Button ID="btnPost" runat="server" Text="Post Announcement" CssClass="btn btn-primary w-100" OnClick="btnPost_Click" />
                </div>
            </div>
        </div>
        <div class="col-lg-7">
            <div class="content-card">
                <div class="card-header-custom"><h5><i class="bi bi-megaphone me-2"></i>My Announcements</h5></div>
                <div class="card-body-custom p-0">
                    <asp:Repeater ID="rptAnnouncements" runat="server" OnItemCommand="rptAnnouncements_ItemCommand">
                        <ItemTemplate>
                            <div class="p-3 border-bottom">
                                <div class="d-flex justify-content-between">
                                    <h6 class="mb-1"><%# Eval("Title") %></h6>
                                    <asp:LinkButton runat="server" CommandName="DeleteAnn" CommandArgument='<%# Eval("AnnouncementID") %>' CssClass="btn btn-sm btn-outline-danger" CausesValidation="false" OnClientClick="return confirm('Delete?');"><i class="bi bi-trash"></i></asp:LinkButton>
                                </div>
                                <p class="text-muted small mb-1"><%# Eval("Message") %></p>
                                <small class="text-muted"><%# Eval("DateCreated", "{0:MMM dd, yyyy hh:mm tt}") %></small>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
