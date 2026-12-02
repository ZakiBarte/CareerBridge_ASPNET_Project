<%@ Page Title="Employers" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Employers.aspx.cs" Inherits="CareerBridge.Employers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="page-head">
  <div class="container">
    <h1>Employers</h1>
    <p>Approve or reject new employer accounts</p>
  </div>
</section>


<main class="container py-4 flex-grow-1">
  <div class="sq-card p-3 mb-3">
    <div class="row g-2 align-items-end">
      <div class="col-md-4">
        <asp:Label ID="lblStatusFilter" runat="server" Text="Approval status" AssociatedControlID="ddlStatus" CssClass="form-label"></asp:Label>
        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
          <asp:ListItem>All</asp:ListItem>
          <asp:ListItem Selected="True">Pending</asp:ListItem>
          <asp:ListItem>Approved</asp:ListItem>
          <asp:ListItem>Rejected</asp:ListItem>
        </asp:DropDownList>
      </div>
      <div class="col-md-2 d-grid"><asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn btn-primary" OnClick="btnFilter_Click" /></div>
    </div>
  </div>
  <div class="sq-card">
    <div class="table-responsive">
      <!-- Bind gvEmployers. Fields: EmployerID, CompanyName, Email, RegisteredDate, ApprovalStatus -->
      <asp:GridView ID="gvEmployers" runat="server" AutoGenerateColumns="False" DataKeyNames="EmployerID" GridLines="None" CssClass="table table-hover mb-0 align-middle" HeaderStyle-CssClass="gv-head" OnRowCommand="gvEmployers_RowCommand">
  <Columns>
    <asp:BoundField DataField="CompanyName" HeaderText="Company" />
    <asp:BoundField DataField="Email" HeaderText="Email" />
    <asp:BoundField DataField="RegisteredDate" HeaderText="Registered" DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
    <asp:BoundField DataField="ApprovalStatus" HeaderText="Status" />
    <asp:TemplateField HeaderText="Actions">
      <ItemStyle CssClass="text-nowrap" />
      <ItemTemplate>
        <asp:LinkButton ID="lbtnApprove" runat="server" CommandName="ApproveEmployer" CommandArgument='<%# Eval("EmployerID") %>' CausesValidation="False" CssClass="btn btn-success btn-sm">Approve</asp:LinkButton>
        <asp:LinkButton ID="lbtnReject" runat="server" CommandName="RejectEmployer" CommandArgument='<%# Eval("EmployerID") %>' CausesValidation="False" CssClass="btn btn-outline-danger btn-sm">Reject</asp:LinkButton>
      </ItemTemplate>
    </asp:TemplateField>
  </Columns>
  <EmptyDataTemplate><div class="p-4 text-center text-muted">No records found.</div></EmptyDataTemplate>
</asp:GridView>
    </div>
  </div>
</main>

</asp:Content>
