<%@ Page Title="Categories" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="CareerBridge.Categories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="page-head">
  <div class="container">
    <h1>Categories</h1>
    <p>Add, rename and delete job categories</p>
  </div>
</section>


<main class="container py-4 flex-grow-1">
  <div class="row g-4">
    <div class="col-lg-4">
      <div class="sq-card p-4">
        <h2 class="h6 mb-3">Add a category</h2>
        <asp:Label ID="lblCategoryName" runat="server" Text="Category name" AssociatedControlID="txtCategory" CssClass="form-label"></asp:Label>
        <asp:TextBox ID="txtCategory" runat="server" CssClass="form-control mb-2" MaxLength="100" placeholder="e.g. Agriculture"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="txtCategory" ErrorMessage="Category name is required." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
        <asp:Label ID="lblMessage" runat="server" CssClass="d-block small mb-2"></asp:Label>
        <asp:Button ID="btnAdd" runat="server" Text="Add category" CssClass="btn btn-primary w-100 mt-2" OnClick="btnAdd_Click" />
      </div>
    </div>
    <div class="col-lg-8">
      <div class="sq-card">
        <div class="table-responsive">
          <!-- Bind gvCategories. Fields: CategoryID, CategoryName, JobCount. Only a category with no jobs can be deleted. -->
          <asp:GridView ID="gvCategories" runat="server" AutoGenerateColumns="False" DataKeyNames="CategoryID" GridLines="None" CssClass="table table-hover mb-0 align-middle" HeaderStyle-CssClass="gv-head" OnRowEditing="gvCategories_RowEditing" OnRowCancelingEdit="gvCategories_RowCancelingEdit" OnRowUpdating="gvCategories_RowUpdating" OnRowDeleting="gvCategories_RowDeleting">
  <Columns>
    <asp:BoundField DataField="CategoryName" HeaderText="Category" />
    <asp:BoundField DataField="JobCount" HeaderText="Jobs" ReadOnly="True" />
    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ButtonType="Link" ControlStyle-CssClass="btn btn-outline-primary btn-sm me-1" HeaderText="Actions" />
  </Columns>
  <EmptyDataTemplate><div class="p-4 text-center text-muted">No records found.</div></EmptyDataTemplate>
</asp:GridView>
        </div>
      </div>
    </div>
  </div>
</main>

</asp:Content>
