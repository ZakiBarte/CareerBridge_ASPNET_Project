<%@ Page Title="Manage Jobs" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageJobs.aspx.cs" Inherits="CareerBridge.ManageJobs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="page-head">
  <div class="container">
    <h1>Manage Jobs</h1>
    <p>Edit, close or delete your vacancies</p>
  </div>
</section>


<main class="container py-4 flex-grow-1">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <p class="text-muted mb-0">Employers see their own jobs. The administrator sees all jobs.</p>
    <asp:HyperLink ID="hlNewJob" runat="server" NavigateUrl="~/PostJob.aspx" CssClass="btn btn-primary">+ Post a new job</asp:HyperLink>
  </div>
  <div class="sq-card">
    <div class="table-responsive">
      <!-- Bind gvManageJobs. Fields: JobID, Title, CategoryName, City, Deadline, ApplicantCount, Status -->
      <asp:GridView ID="gvManageJobs" runat="server" AutoGenerateColumns="False" DataKeyNames="JobID" GridLines="None" CssClass="table table-hover mb-0 align-middle" HeaderStyle-CssClass="gv-head" OnRowCommand="gvManageJobs_RowCommand">
  <Columns>
    <asp:BoundField DataField="Title" HeaderText="Title" />
    <asp:BoundField DataField="CategoryName" HeaderText="Category" />
    <asp:BoundField DataField="City" HeaderText="City" />
    <asp:BoundField DataField="Deadline" HeaderText="Deadline" DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
    <asp:TemplateField HeaderText="Applicants">
      <ItemTemplate><asp:HyperLink ID="hlApplicants" runat="server" NavigateUrl='<%# "~/Applicants.aspx?job=" + Eval("JobID") %>' Text='<%# Eval("ApplicantCount") + " applicants" %>'></asp:HyperLink></ItemTemplate>
    </asp:TemplateField>
    <asp:BoundField DataField="Status" HeaderText="Status" />
    <asp:TemplateField HeaderText="Actions">
      <ItemStyle CssClass="text-nowrap" />
      <ItemTemplate>
        <asp:HyperLink ID="hlEdit" runat="server" NavigateUrl='<%# "~/PostJob.aspx?id=" + Eval("JobID") %>' CssClass="btn btn-outline-primary btn-sm">Edit</asp:HyperLink>
        <asp:LinkButton ID="lbtnClose" runat="server" CommandName="CloseJob" CommandArgument='<%# Eval("JobID") %>' CausesValidation="False" CssClass="btn btn-outline-secondary btn-sm">Close</asp:LinkButton>
        <asp:LinkButton ID="lbtnDelete" runat="server" CommandName="DeleteJob" CommandArgument='<%# Eval("JobID") %>' CausesValidation="False" CssClass="btn btn-outline-danger btn-sm" OnClientClick="return confirm('Delete this job? This cannot be undone.');">Delete</asp:LinkButton>
      </ItemTemplate>
    </asp:TemplateField>
  </Columns>
  <EmptyDataTemplate><div class="p-4 text-center text-muted">No records found.</div></EmptyDataTemplate>
</asp:GridView>
    </div>
  </div>
</main>

</asp:Content>
