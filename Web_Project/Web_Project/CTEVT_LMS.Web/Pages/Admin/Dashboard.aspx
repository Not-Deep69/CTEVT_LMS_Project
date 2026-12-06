<%@ Page Language="C#" MasterPageFile="~/Masterpages/Admin.master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="CTEVT_LMS.Web.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header"><h2>Admin Dashboard</h2><p>System overview and management</p></div>
    <div class="row g-4 mb-4">
        <div class="col-md-3 col-6"><div class="stat-card"><div class="d-flex align-items-center gap-3"><div class="stat-icon blue"><i class="bi bi-people"></i></div><div><div class="stat-value"><asp:Label ID="lblUsers" runat="server" Text="0" /></div><div class="stat-label">Total Users</div></div></div></div></div>
        <div class="col-md-3 col-6"><div class="stat-card"><div class="d-flex align-items-center gap-3"><div class="stat-icon green"><i class="bi bi-book"></i></div><div><div class="stat-value"><asp:Label ID="lblCourses" runat="server" Text="0" /></div><div class="stat-label">Courses</div></div></div></div></div>
        <div class="col-md-3 col-6"><div class="stat-card"><div class="d-flex align-items-center gap-3"><div class="stat-icon orange"><i class="bi bi-person-check"></i></div><div><div class="stat-value"><asp:Label ID="lblEnrollments" runat="server" Text="0" /></div><div class="stat-label">Enrollments</div></div></div></div></div>
        <div class="col-md-3 col-6"><div class="stat-card"><div class="d-flex align-items-center gap-3"><div class="stat-icon red"><i class="bi bi-tags"></i></div><div><div class="stat-value"><asp:Label ID="lblCategories" runat="server" Text="0" /></div><div class="stat-label">Categories</div></div></div></div></div>
    </div>
    <div class="row g-4">
        <div class="col-lg-6"><div class="content-card"><div class="card-header-custom"><h5><i class="bi bi-people me-2"></i>Recent Users</h5></div><div class="card-body-custom p-0">
            <asp:Repeater ID="rptUsers" runat="server"><ItemTemplate><div class="d-flex align-items-center p-3 border-bottom"><div class="user-avatar me-3"><%# Eval("Name").ToString()[0] %></div><div class="flex-fill"><h6 class="mb-0"><%# Eval("Name") %></h6><small class="text-muted"><%# Eval("Email") %> · <%# Eval("RoleName") %></small></div></div></ItemTemplate></asp:Repeater>
        </div></div></div>
        <div class="col-lg-6"><div class="content-card"><div class="card-header-custom"><h5><i class="bi bi-book me-2"></i>Recent Courses</h5></div><div class="card-body-custom p-0">
            <asp:Repeater ID="rptCourses" runat="server"><ItemTemplate><div class="d-flex align-items-center p-3 border-bottom"><div class="me-3"><div style="width:40px;height:40px;border-radius:var(--radius);background:var(--primary);display:flex;align-items:center;justify-content:center;color:#fff;"><i class="bi bi-book"></i></div></div><div class="flex-fill"><h6 class="mb-0"><%# Eval("Title") %></h6><small class="text-muted"><%# Eval("TutorName") %> · <%# Eval("EnrollmentCount") %> students</small></div></div></ItemTemplate></asp:Repeater>
        </div></div></div>
    </div>
</asp:Content>
