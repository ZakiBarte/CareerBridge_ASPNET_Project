<%@ Page Title="My Applications" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyApplications.aspx.cs" Inherits="CareerBridge.MyApplications" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="page-head">
  <div class="container">
    <h1>My Applications</h1>
    <p>Follow the status of every job you applied for</p>
  </div>
</section>


<main class="container py-4 flex-grow-1">
  <div class="row g-3 mb-4">
    <div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblTotalApps" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Total applications</div></div></div><div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblPendingApps" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Pending</div></div></div><div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblShortlistedApps" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Shortlisted</div></div></div><div class="col-6 col-lg-3"><div class="sq-card stat-card p-3"><div class="num"><asp:Label ID="lblHiredApps" runat="server" Text="0"></asp:Label></div><div class="text-muted small">Hired</div></div></div>
  </div>
  <div class="sq-card">
    <div class="table-responsive">
      <!-- Bind gvMyApplications. Fields: ApplicationID, JobID, Title, CompanyName, City, AppliedDate, Status -->
      <asp:GridView ID="gvMyApplications" runat="server" AutoGenerateColumns="False" DataKeyNames="ApplicationID" GridLines="None" CssClass="table table-hover mb-0 align-middle" HeaderStyle-CssClass="gv-head">
  <Columns>
    <asp:BoundField DataField="Title" HeaderText="Job" />
    <asp:BoundField DataField="CompanyName" HeaderText="Company" />
    <asp:BoundField DataField="City" HeaderText="City" />
    <asp:BoundField DataField="AppliedDate" HeaderText="Applied date" DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
    <asp:BoundField DataField="Status" HeaderText="Status" />
  </Columns>
  <EmptyDataTemplate><div class="p-4 text-center text-muted">No records found.</div></EmptyDataTemplate>
</asp:GridView>
    </div>
  </div>
</main>

</asp:Content>
