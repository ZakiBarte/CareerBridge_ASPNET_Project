<%@ Page Title="Users" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="CareerBridge.Users" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="page-head">
  <div class="container">
    <h1>Users</h1>
    <p>Activate or deactivate user accounts</p>
  </div>
</section>


<main class="container py-4 flex-grow-1">
  <div class="sq-card p-3 mb-3">
    <div class="row g-2 align-items-end">
      <div class="col-md-5">
        <asp:Label ID="lblSearch" runat="server" Text="Search by name or email" AssociatedControlID="txtSearch" CssClass="form-label"></asp:Label>
        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search users"></asp:TextBox>
      </div>
      <div class="col-md-3">
        <asp:Label ID="lblRole" runat="server" Text="Role" AssociatedControlID="ddlRole" CssClass="form-label"></asp:Label>
        <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select">
          <asp:ListItem Text="All roles" Value=""></asp:ListItem>
          <asp:ListItem Text="Job Seeker" Value="JobSeeker"></asp:ListItem>
          <asp:ListItem Text="Employer" Value="Employer"></asp:ListItem>
          <asp:ListItem Text="Admin" Value="Admin"></asp:ListItem>
        </asp:DropDownList>
      </div>
      <div class="col-md-2 d-grid"><asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" /></div>
    </div>
  </div>
    <asp:Label ID="lblMessage" runat="server" CssClass="d-block small mb-2"></asp:Label>
  <div class="sq-card">
    <div class="table-responsive">
      <!-- Bind gvUsers. Fields: UserID, FullName, Email, Role, CreatedDate, IsActive -->
      <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" DataKeyNames="UserID" GridLines="None" CssClass="table table-hover mb-0 align-middle" HeaderStyle-CssClass="gv-head" OnRowCommand="gvUsers_RowCommand">
  <Columns>
    <asp:BoundField DataField="FullName" HeaderText="Name" />
    <asp:BoundField DataField="Email" HeaderText="Email" />
    <asp:BoundField DataField="Role" HeaderText="Role" />
    <asp:BoundField DataField="CreatedDate" HeaderText="Created" DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
    <asp:TemplateField HeaderText="Status">
      <ItemTemplate><asp:Label ID="lblUserStatus" runat="server" Text='<%# (bool)Eval("IsActive") ? "Active" : "Inactive" %>'></asp:Label></ItemTemplate>
    </asp:TemplateField>
    <asp:TemplateField HeaderText="Action">
      <ItemTemplate><asp:LinkButton ID="lbtnToggle" runat="server" CommandName="ToggleUser" CommandArgument='<%# Eval("UserID") %>' CausesValidation="False" CssClass="btn btn-outline-secondary btn-sm" Text='<%# (bool)Eval("IsActive") ? "Deactivate" : "Activate" %>'></asp:LinkButton></ItemTemplate>
    </asp:TemplateField>
  </Columns>
  <EmptyDataTemplate><div class="p-4 text-center text-muted">No records found.</div></EmptyDataTemplate>
</asp:GridView>
    </div>
  </div>
</main>

</asp:Content>
