<%@ Page Title="Access Denied" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AccessDenied.aspx.cs" Inherits="CareerBridge.AccessDenied" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<main class="container py-5 flex-grow-1 d-flex align-items-center justify-content-center">
  <div class="sq-card p-5 text-center shadow-sm" style="max-width:520px">
    <div style="font-size:3.5rem">&#128274;</div>
    <h1 class="h3 mt-2">Access denied</h1>
    <p class="text-muted">You do not have permission to open this page. Please log in with an account that has the right role.</p>
    <div class="d-flex gap-2 justify-content-center">
      <asp:HyperLink ID="hlGoHome" runat="server" NavigateUrl="~/Default.aspx" CssClass="btn btn-primary">Go to Home</asp:HyperLink>
      <asp:HyperLink ID="hlGoLogin" runat="server" NavigateUrl="~/Login.aspx" CssClass="btn btn-outline-primary">Login</asp:HyperLink>
    </div>
  </div>
</main>

</asp:Content>
