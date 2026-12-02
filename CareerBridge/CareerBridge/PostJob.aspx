<%@ Page Title="Post a Job" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PostJob.aspx.cs" Inherits="CareerBridge.PostJob" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="page-head">
  <div class="container">
    <h1>Post a Job</h1>
    <p>Publish a new vacancy for job seekers</p>
  </div>
</section>


<main class="container py-4 flex-grow-1">
  <div class="row g-4">
    <div class="col-lg-8">
      <div class="sq-card p-4">
        <h2 class="h5 mb-4">Job details</h2>
        <div class="row g-3">
          <div class="col-12">
            <asp:Label ID="lblTitle" runat="server" Text="Job title" AssociatedControlID="txtTitle" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" MaxLength="100" placeholder="e.g. Junior Web Developer"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" ErrorMessage="Job title is required." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
          </div>
          <div class="col-md-6">
            <asp:Label ID="lblCategory" runat="server" Text="Category" AssociatedControlID="ddlCategory" CssClass="form-label"></asp:Label>
            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select" AppendDataBoundItems="True" DataTextField="CategoryName" DataValueField="CategoryID"><asp:ListItem Text="-- Select category --" Value=""></asp:ListItem></asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="ddlCategory" ErrorMessage="Please select a category." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
          </div>
          <div class="col-md-6">
            <asp:Label ID="lblCity" runat="server" Text="City" AssociatedControlID="ddlCity" CssClass="form-label"></asp:Label>
            <asp:DropDownList ID="ddlCity" runat="server" CssClass="form-select">
              <asp:ListItem Text="-- Select city --" Value=""></asp:ListItem><asp:ListItem>Hargeysa</asp:ListItem><asp:ListItem>Borama</asp:ListItem><asp:ListItem>Berbera</asp:ListItem><asp:ListItem>Burao</asp:ListItem><asp:ListItem>Erigavo</asp:ListItem><asp:ListItem>Las Anod</asp:ListItem><asp:ListItem>Gabiley</asp:ListItem>
            </asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="ddlCity" ErrorMessage="Please select a city." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
          </div>
          <div class="col-md-6">
            <asp:Label ID="lblSalary" runat="server" Text="Salary (USD per month) - optional" AssociatedControlID="txtSalary" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="txtSalary" runat="server" CssClass="form-control" TextMode="Number" placeholder="e.g. 600"></asp:TextBox>
            <asp:RangeValidator ID="rvSalary" runat="server" ControlToValidate="txtSalary" Type="Double" MinimumValue="0" MaximumValue="99999999" ErrorMessage="Salary must be a number from 0 to 99,999,999." CssClass="field-error" Display="Dynamic"></asp:RangeValidator>
          </div>
          <div class="col-md-6">
            <asp:Label ID="lblDeadline" runat="server" Text="Application deadline" AssociatedControlID="txtDeadline" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="txtDeadline" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvDeadline" runat="server" ControlToValidate="txtDeadline" ErrorMessage="Deadline is required." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
          </div>
          <div class="col-12">
            <asp:Label ID="lblDescription" runat="server" Text="Job description" AssociatedControlID="txtDescription" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="7" placeholder="Describe the job, the duties and the requirements"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvDescription" runat="server" ControlToValidate="txtDescription" ErrorMessage="Job description is required." CssClass="field-error" Display="Dynamic"></asp:RequiredFieldValidator>
          </div>
        </div>
        <div class="mt-4 d-flex gap-2">
          <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="btn btn-primary px-4" OnClick="btnSubmit_Click" />
          <asp:HyperLink ID="hlCancel" runat="server" NavigateUrl="~/ManageJobs.aspx" CssClass="btn btn-outline-secondary px-4">Cancel</asp:HyperLink>
        </div>
      </div>
    </div>
    <div class="col-lg-4">
      <div class="sq-card p-4 mb-3">
        <h2 class="h6">Before you post</h2>
        <ul class="small text-muted ps-3 mb-0">
          <li>Your company account must be <strong>Approved</strong>.</li>
          <li>The deadline must be a future date.</li>
          <li>The job is shown in the search results until its deadline.</li>
        </ul>
      </div>
      <!-- Panel for messages: success, or "Your account is still Pending" -->
      <asp:Panel ID="pnlMessage" runat="server" CssClass="alert alert-warning small mb-0" Visible="false">
        <asp:Label ID="lblMessage" runat="server"></asp:Label>
      </asp:Panel>
    </div>
  </div>
</main>

</asp:Content>
