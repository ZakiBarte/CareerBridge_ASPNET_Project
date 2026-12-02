<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="CareerBridge.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<main class="container py-5 flex-grow-1 d-flex align-items-center justify-content-center">
  <div class="sq-card auth-card w-100 p-4 p-md-5 shadow-sm" style="max-width:560px">
    <div class="text-center mb-4">
      <h1 class="h3 mb-1">Create your account</h1>
      <p class="text-muted mb-0">Join CareerBridge as a job seeker or an employer</p>
    </div>

    <asp:ValidationSummary ID="vsRegister" runat="server" CssClass="alert alert-danger py-2 small" HeaderText="Please fix these errors:" />

    <div class="mb-3">
      <asp:Label ID="lblFullName" runat="server" Text="Full name" AssociatedControlID="txtFullName" CssClass="form-label"></asp:Label>
      <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" MaxLength="100" placeholder="Your full name"></asp:TextBox>
      <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Full name is required." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
    </div>
    <div class="mb-3">
      <asp:Label ID="lblEmail" runat="server" Text="Email" AssociatedControlID="txtEmail" CssClass="form-label"></asp:Label>
      <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" MaxLength="100" placeholder="name@example.com"></asp:TextBox>
      <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
      <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Enter a valid email address." ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" CssClass="field-error" Display="Dynamic"></asp:RegularExpressionValidator>
    </div>
    <div class="mb-3">
      <asp:Label ID="lblRole" runat="server" Text="I am registering as" AssociatedControlID="ddlRole" CssClass="form-label"></asp:Label>
      <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select">
        <asp:ListItem Text="-- Select role --" Value=""></asp:ListItem>
        <asp:ListItem Text="Job Seeker" Value="JobSeeker"></asp:ListItem>
        <asp:ListItem Text="Employer" Value="Employer"></asp:ListItem>
      </asp:DropDownList>
      <asp:RequiredFieldValidator ID="rfvRole" runat="server" ControlToValidate="ddlRole" ErrorMessage="Please select a role." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
    </div>
    <div class="mb-3">
      <asp:Label ID="lblCompany" runat="server" Text="Company name (employers only)" AssociatedControlID="txtCompany" CssClass="form-label"></asp:Label>
      <asp:TextBox ID="txtCompany" runat="server" CssClass="form-control" MaxLength="100" placeholder="Name of your company"></asp:TextBox>
      <div class="form-text">An employer account stays <strong>Pending</strong> until the administrator approves it.</div>
    </div>
    <div class="row g-3 mb-4">
      <div class="col-md-6">
        <asp:Label ID="lblPassword" runat="server" Text="Password" AssociatedControlID="txtPassword" CssClass="form-label"></asp:Label>
        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
      </div>
      <div class="col-md-6">
        <asp:Label ID="lblConfirm" runat="server" Text="Confirm password" AssociatedControlID="txtConfirm" CssClass="form-label"></asp:Label>
        <asp:TextBox ID="txtConfirm" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirm" ErrorMessage="Please confirm the password." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
        <asp:CompareValidator ID="cvConfirm" runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtPassword" ErrorMessage="The two passwords do not match." CssClass="field-error" Display="Dynamic"></asp:CompareValidator>
      </div>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="d-block small mb-2"></asp:Label>
    <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn btn-primary w-100 py-2" OnClick="btnRegister_Click" />

    <p class="text-center small text-muted mt-4 mb-0">Already have an account? <a href="Login.aspx">Login</a></p>
  </div>
</main>

</asp:Content>
