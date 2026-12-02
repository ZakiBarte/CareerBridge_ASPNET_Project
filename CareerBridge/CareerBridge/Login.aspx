<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="CareerBridge.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<main class="container py-5 flex-grow-1 d-flex align-items-center justify-content-center">
  <div class="sq-card auth-card w-100 p-4 p-md-5 shadow-sm">
    <div class="text-center mb-4">
      <img src="Images/logo.svg" alt="" width="56" height="56" />
      <h1 class="h3 mt-3 mb-1">Welcome back</h1>
      <p class="text-muted mb-0">Log in to your CareerBridge account</p>
    </div>

    <div class="mb-3">
      <asp:Label ID="lblEmail" runat="server" Text="Email" AssociatedControlID="txtEmail" CssClass="form-label"></asp:Label>
      <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="name@example.com"></asp:TextBox>
      <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
    </div>
    <div class="mb-3">
      <asp:Label ID="lblPassword" runat="server" Text="Password" AssociatedControlID="txtPassword" CssClass="form-label"></asp:Label>
      <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
      <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="text-danger small d-block mb-2"></asp:Label>
    <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-primary w-100 py-2" OnClick="btnLogin_Click" />

    <p class="text-center small text-muted mt-4 mb-0">New to CareerBridge? <a href="Register.aspx">Create an account</a></p>
  </div>
</main>

</asp:Content>
