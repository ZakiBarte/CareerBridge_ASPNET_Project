<%@ Page Title="Reports" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="CareerBridge.Reports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="page-head">
  <div class="container">
    <h1>Reports</h1>
    <p>System reports for the administrator</p>
  </div>
</section>


<main class="container py-4 flex-grow-1">
  <div class="sq-card p-3 mb-4">
    <div class="row g-2 align-items-end">
      <div class="col-md-4">
        <asp:Label ID="lblMonth" runat="server" Text="Month" AssociatedControlID="ddlMonth" CssClass="form-label"></asp:Label>
        <asp:DropDownList ID="ddlMonth" runat="server" CssClass="form-select">
          <asp:ListItem Text="All months" Value=""></asp:ListItem>
        </asp:DropDownList>
      </div>
      <div class="col-md-2 d-grid"><asp:Button ID="btnShow" runat="server" Text="Show" CssClass="btn btn-primary" OnClick="btnShow_Click" /></div>
    </div>
    <asp:Label ID="lblReportInfo" runat="server" CssClass="d-block small text-muted mt-2"></asp:Label>
  </div>

  <div class="sq-card mb-4">
    <div class="p-3 border-bottom"><h2 class="h6 mb-0">1. Jobs per category</h2></div>
    <div class="table-responsive">
      <asp:GridView ID="gvJobsPerCategory" runat="server" AutoGenerateColumns="False" GridLines="None" CssClass="table table-hover mb-0 align-middle" HeaderStyle-CssClass="gv-head">
  <Columns>
    <asp:BoundField DataField="CategoryName" HeaderText="Category" />
    <asp:BoundField DataField="TotalJobs" HeaderText="Total jobs" />
    <asp:BoundField DataField="OpenJobs" HeaderText="Open jobs" />
    <asp:BoundField DataField="ClosedJobs" HeaderText="Closed jobs" />
  </Columns>
  <EmptyDataTemplate><div class="p-4 text-center text-muted">No records found.</div></EmptyDataTemplate>
</asp:GridView>
    </div>
  </div>
  <div class="sq-card mb-4">
    <div class="p-3 border-bottom"><h2 class="h6 mb-0">2. Applications per job</h2></div>
    <div class="table-responsive">
      <asp:GridView ID="gvApplicationsPerJob" runat="server" AutoGenerateColumns="False" GridLines="None" CssClass="table table-hover mb-0 align-middle" HeaderStyle-CssClass="gv-head">
  <Columns>
    <asp:BoundField DataField="Title" HeaderText="Job title" />
    <asp:BoundField DataField="CompanyName" HeaderText="Company" />
    <asp:BoundField DataField="Deadline" HeaderText="Deadline" DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
    <asp:BoundField DataField="TotalApplications" HeaderText="Applications" />
    <asp:BoundField DataField="Shortlisted" HeaderText="Shortlisted" />
    <asp:BoundField DataField="Hired" HeaderText="Hired" />
  </Columns>
  <EmptyDataTemplate><div class="p-4 text-center text-muted">No records found.</div></EmptyDataTemplate>
</asp:GridView>
    </div>
  </div>
  <div class="sq-card mb-4">
    <div class="p-3 border-bottom"><h2 class="h6 mb-0">3. Monthly activity</h2></div>
    <div class="table-responsive">
      <asp:GridView ID="gvMonthlyActivity" runat="server" AutoGenerateColumns="False" GridLines="None" CssClass="table table-hover mb-0 align-middle" HeaderStyle-CssClass="gv-head">
  <Columns>
    <asp:BoundField DataField="MonthName" HeaderText="Month" />
    <asp:BoundField DataField="NewUsers" HeaderText="New users" />
    <asp:BoundField DataField="NewJobs" HeaderText="New jobs" />
    <asp:BoundField DataField="NewApplications" HeaderText="New applications" />
  </Columns>
  <EmptyDataTemplate><div class="p-4 text-center text-muted">No records found.</div></EmptyDataTemplate>
</asp:GridView>
    </div>
  </div>
  <div class="sq-card mb-4">
    <div class="p-3 border-bottom"><h2 class="h6 mb-0">4. Employer approval list</h2></div>
    <div class="table-responsive">
      <asp:GridView ID="gvEmployerApproval" runat="server" AutoGenerateColumns="False" GridLines="None" CssClass="table table-hover mb-0 align-middle" HeaderStyle-CssClass="gv-head">
  <Columns>
    <asp:BoundField DataField="CompanyName" HeaderText="Company" />
    <asp:BoundField DataField="Email" HeaderText="Email" />
    <asp:BoundField DataField="RegisteredDate" HeaderText="Registered" DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
    <asp:BoundField DataField="ApprovalStatus" HeaderText="Status" />
  </Columns>
  <EmptyDataTemplate><div class="p-4 text-center text-muted">No records found.</div></EmptyDataTemplate>
</asp:GridView>
    </div>
  </div>
</main>

</asp:Content>
