<%@ Page Title="Job Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="JobDetails.aspx.cs" Inherits="CareerBridge.JobDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<main class="container py-4 flex-grow-1">
  <nav aria-label="breadcrumb">
    <ol class="breadcrumb">
      <li class="breadcrumb-item"><a href="Default.aspx">Home</a></li>
      <li class="breadcrumb-item"><a href="Jobs.aspx">Find Jobs</a></li>
      <li class="breadcrumb-item active" aria-current="page">Job details</li>
    </ol>
  </nav>

  <div class="row g-4">
    <div class="col-lg-8">
      <div class="sq-card p-4 mb-4">
        <div class="d-flex gap-3 align-items-center mb-3">
          <div class="co-logo lg generic">&#128188;</div>
          <div>
            <h1 class="h3 mb-1"><asp:Label ID="lblTitle" runat="server" Text="Job title"></asp:Label></h1>
            <div class="text-muted"><asp:Label ID="lblCompany" runat="server" Text="Company name"></asp:Label></div>
          </div>
        </div>
        <div class="d-flex flex-wrap gap-2">
          <asp:Label ID="lblCategory" runat="server" Text="Category" CssClass="badge text-bg-light border"></asp:Label>
          <asp:Label ID="lblCity" runat="server" Text="City" CssClass="badge text-bg-light border"></asp:Label>
          <asp:Label ID="lblStatus" runat="server" Text="Open" CssClass="badge bg-success"></asp:Label>
        </div>
      </div>

      <div class="sq-card p-4">
        <h2 class="h5">Job description</h2>
        <asp:Label ID="lblDescription" runat="server" Text="The job description is shown here." CssClass="d-block" style="white-space:pre-line"></asp:Label>
      </div>
    </div>

    <aside class="col-lg-4">
      <div class="sq-card p-4 mb-4">
        <div class="salary fs-3"><asp:Label ID="lblSalary" runat="server" Text="$0"></asp:Label> <span class="fs-6 text-muted fw-normal">/ month</span></div>
        <hr />
        <dl class="row small mb-3">
          <dt class="col-5 text-muted fw-normal">Posted</dt><dd class="col-7 mb-1"><asp:Label ID="lblPostedDate" runat="server"></asp:Label></dd>
          <dt class="col-5 text-muted fw-normal">Deadline</dt><dd class="col-7 mb-0"><asp:Label ID="lblDeadline" runat="server"></asp:Label></dd>
        </dl>
        <div class="d-grid gap-2">
          <asp:Button ID="btnApply" runat="server" Text="Apply for this job" CssClass="btn btn-primary btn-lg" OnClick="btnApply_Click" />
          <asp:Button ID="btnSave" runat="server" Text="&#9734; Save job" CssClass="btn btn-outline-secondary" OnClick="btnSave_Click" />
        </div>
      </div>

      <!-- Panel for messages: "Application sent", "You have already applied", ... -->
      <asp:Panel ID="pnlMessage" runat="server" CssClass="alert alert-info small mb-0" Visible="false">
        <asp:Label ID="lblMessage" runat="server"></asp:Label>
      </asp:Panel>
    </aside>
  </div>
</main>

</asp:Content>
