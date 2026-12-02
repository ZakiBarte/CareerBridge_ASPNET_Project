<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="CareerBridge.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="page-head">
  <div class="container">
    <h1>Dashboard</h1>
    <p>A summary of your activity</p>
  </div>
</section>


<main class="container py-4 flex-grow-1">
  <!-- The dashboard is different for each role. In C# show only the Panel of the logged-in role (Visible = true / false). -->

  <asp:Panel ID="pnlSeeker" runat="server" CssClass="mb-5">
    <h2 class="h4 mb-3">Job Seeker dashboard</h2>
    <div class="row g-3 mb-4">
      <div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblSeekerApplications" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Applications sent</div></div></div><div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblSeekerSaved" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Saved jobs</div></div></div><div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblSeekerShortlisted" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Shortlisted</div></div></div><div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblSeekerHired" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Hired</div></div></div>
    </div>
    <div class="sq-card">
      <div class="d-flex justify-content-between align-items-center p-3 border-bottom"><h3 class="h6 mb-0">Recent applications</h3><a href="MyApplications.aspx" class="small">View all</a></div>
      <div class="table-responsive">
        <asp:GridView ID="gvSeekerRecent" runat="server" AutoGenerateColumns="False" GridLines="None" CssClass="table table-hover mb-0 align-middle" HeaderStyle-CssClass="gv-head">
  <Columns>
    <asp:BoundField DataField="Title" HeaderText="Job" />
    <asp:BoundField DataField="CompanyName" HeaderText="Company" />
    <asp:BoundField DataField="AppliedDate" HeaderText="Applied" DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
    <asp:BoundField DataField="Status" HeaderText="Status" />
  </Columns>
  <EmptyDataTemplate><div class="p-4 text-center text-muted">No records found.</div></EmptyDataTemplate>
</asp:GridView>
      </div>
    </div>
  </asp:Panel>

  <asp:Panel ID="pnlEmployer" runat="server" CssClass="mb-5">
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-3">
      <h2 class="h4 mb-0">Employer dashboard</h2>
      <div>Account status: <asp:Label ID="lblApprovalStatus" runat="server" Text="Pending" CssClass="badge bg-warning text-dark"></asp:Label></div>
    </div>
    <div class="row g-3 mb-4">
      <div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblEmployerOpenJobs" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Open jobs</div></div></div><div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblEmployerApplicants" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Total applicants</div></div></div><div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblEmployerShortlisted" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Shortlisted</div></div></div><div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblEmployerHired" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Hired</div></div></div>
    </div>
    <div class="sq-card">
      <div class="d-flex justify-content-between align-items-center p-3 border-bottom"><h3 class="h6 mb-0">Latest applicants</h3><a href="Applicants.aspx" class="small">View all</a></div>
      <div class="table-responsive">
        <asp:GridView ID="gvEmployerRecent" runat="server" AutoGenerateColumns="False" GridLines="None" CssClass="table table-hover mb-0 align-middle" HeaderStyle-CssClass="gv-head">
  <Columns>
    <asp:BoundField DataField="FullName" HeaderText="Applicant" />
    <asp:BoundField DataField="Title" HeaderText="Job" />
    <asp:BoundField DataField="AppliedDate" HeaderText="Applied" DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
    <asp:BoundField DataField="Status" HeaderText="Status" />
  </Columns>
  <EmptyDataTemplate><div class="p-4 text-center text-muted">No records found.</div></EmptyDataTemplate>
</asp:GridView>
      </div>
    </div>
  </asp:Panel>

  <asp:Panel ID="pnlAdmin" runat="server" CssClass="mb-3">
    <h2 class="h4 mb-3">Administrator dashboard</h2>
    <div class="row g-3 mb-4">
      <div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblAdminPendingEmployers" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Pending employers</div></div></div><div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblAdminUsers" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Total users</div></div></div><div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblAdminOpenJobs" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Open jobs</div></div></div><div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblAdminApplications" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Applications</div></div></div>
    </div>
    <div class="row g-3">
      <div class="col-md-3"><a href="Employers.aspx" class="btn btn-outline-primary w-100">Approve employers</a></div>
      <div class="col-md-3"><a href="Users.aspx" class="btn btn-outline-primary w-100">Manage users</a></div>
      <div class="col-md-3"><a href="Categories.aspx" class="btn btn-outline-primary w-100">Manage categories</a></div>
      <div class="col-md-3"><a href="Reports.aspx" class="btn btn-outline-primary w-100">View reports</a></div>
    </div>
  </asp:Panel>
</main>

</asp:Content>
