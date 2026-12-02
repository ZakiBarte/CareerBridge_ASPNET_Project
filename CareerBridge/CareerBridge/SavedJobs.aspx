<%@ Page Title="Saved Jobs" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SavedJobs.aspx.cs" Inherits="CareerBridge.SavedJobs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="page-head">
  <div class="container">
    <h1>Saved Jobs</h1>
    <p>Jobs you saved to apply later</p>
  </div>
</section>


<main class="container py-4 flex-grow-1">
  <div class="row"><div class="col-lg-9">
    <asp:Label ID="lblEmpty" runat="server" Text="You have not saved any jobs yet." CssClass="text-muted d-block mb-3" Visible="false"></asp:Label>
    <!-- Bind rptSavedJobs. Fields: SavedID, JobID, Title, CompanyName, CategoryName, City, Salary, Deadline -->
    <asp:Repeater ID="rptSavedJobs" runat="server" OnItemCommand="rptSavedJobs_ItemCommand">
      <ItemTemplate>
        <div class="mb-3">
<div class="sq-card job-card p-3">
  <div class="d-flex gap-3">
    <div class="co-logo generic">&#128188;</div>
    <div class="flex-grow-1">
      <div class="d-flex flex-wrap justify-content-between gap-2">
        <div>
          <h5 class="mb-0"><a href="JobDetails.aspx?id=<%# Eval("JobID") %>" class="text-decoration-none text-dark"><%# Eval("Title") %></a></h5>
          <div class="text-muted small"><%# Eval("CompanyName") %></div>
        </div>
        <div class="salary">$<%# Eval("Salary", "{0:N0}") %> <span class="text-muted fw-normal small">/ month</span></div>
      </div>
      <div class="my-2 small">
        <span class="badge text-bg-light border"><%# Eval("CategoryName") %></span>
        <span class="badge text-bg-light border">&#128205; <%# Eval("City") %></span>
        <span class="text-muted ms-1">Deadline: <%# Eval("Deadline", "{0:dd MMM yyyy}") %></span>
      </div>
      <asp:HyperLink ID="hlViewApply" runat="server" NavigateUrl='<%# "~/JobDetails.aspx?id=" + Eval("JobID") %>' CssClass="btn btn-primary btn-sm">View &amp; Apply</asp:HyperLink>
      <asp:LinkButton ID="lbtnRemove" runat="server" CommandName="RemoveSaved" CommandArgument='<%# Eval("SavedID") %>' CausesValidation="False" CssClass="btn btn-outline-danger btn-sm">Remove</asp:LinkButton>
    </div>
  </div>
</div>
        </div>
      </ItemTemplate>
    </asp:Repeater>
  </div></div>
</main>

</asp:Content>
