<%@ Page Title="Applicants" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Applicants.aspx.cs" Inherits="CareerBridge.Applicants" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="page-head">
  <div class="container">
    <h1>Applicants</h1>
    <p>Review applications, download CVs and set the status</p>
  </div>
</section>


<main class="container py-4 flex-grow-1">
  <div class="sq-card p-3 mb-3">
    <div class="row g-2 align-items-end">
      <div class="col-md-6">
        <asp:Label ID="lblJob" runat="server" Text="Choose a job" AssociatedControlID="ddlJob" CssClass="form-label"></asp:Label>
        <asp:DropDownList ID="ddlJob" runat="server" CssClass="form-select" DataTextField="Title" DataValueField="JobID"></asp:DropDownList>
      </div>
      <div class="col-md-2 d-grid"><asp:Button ID="btnShow" runat="server" Text="Show" CssClass="btn btn-primary" OnClick="btnShow_Click" /></div>
    </div>
  </div>
  <div class="sq-card">
    <div class="p-3 border-bottom"><h2 class="h6 mb-0">Applicants for: <asp:Label ID="lblJobTitle" runat="server"></asp:Label></h2></div>
    <div class="table-responsive">
      <!-- Bind gvApplicants. Fields: ApplicationID, FullName, Email, Phone, City, AppliedDate, Status -->
      <asp:GridView ID="gvApplicants" runat="server" AutoGenerateColumns="False" DataKeyNames="ApplicationID" GridLines="None" CssClass="table table-hover mb-0 align-middle" HeaderStyle-CssClass="gv-head" OnRowCommand="gvApplicants_RowCommand">
  <Columns>
    <asp:TemplateField HeaderText="Applicant">
      <ItemTemplate><span class="fw-semibold"><%# Eval("FullName") %></span><div class="small text-muted"><%# Eval("Email") %></div></ItemTemplate>
    </asp:TemplateField>
    <asp:BoundField DataField="Phone" HeaderText="Phone" />
    <asp:BoundField DataField="City" HeaderText="City" />
    <asp:BoundField DataField="AppliedDate" HeaderText="Applied" DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
    <asp:TemplateField HeaderText="CV">
      <ItemTemplate><asp:LinkButton ID="lbtnCV" runat="server" CommandName="DownloadCV" CommandArgument='<%# Eval("ApplicationID") %>' CausesValidation="False" CssClass="btn btn-outline-primary btn-sm">Download CV</asp:LinkButton></ItemTemplate>
    </asp:TemplateField>
    <asp:TemplateField HeaderText="Status">
      <ItemStyle Width="170px" />
      <ItemTemplate>
        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select form-select-sm" SelectedValue='<%# Eval("Status") %>'>
          <asp:ListItem>Pending</asp:ListItem>
          <asp:ListItem>Shortlisted</asp:ListItem>
          <asp:ListItem>Rejected</asp:ListItem>
          <asp:ListItem>Hired</asp:ListItem>
        </asp:DropDownList>
      </ItemTemplate>
    </asp:TemplateField>
    <asp:TemplateField>
      <ItemTemplate><asp:LinkButton ID="lbtnSaveStatus" runat="server" CommandName="SaveStatus" CommandArgument='<%# Eval("ApplicationID") %>' CausesValidation="False" CssClass="btn btn-primary btn-sm">Save</asp:LinkButton></ItemTemplate>
    </asp:TemplateField>
  </Columns>
  <EmptyDataTemplate><div class="p-4 text-center text-muted">No records found.</div></EmptyDataTemplate>
</asp:GridView>
    </div>
  </div>
  <asp:Label ID="lblMessage" runat="server" CssClass="d-block small mt-3"></asp:Label>
</main>

</asp:Content>
