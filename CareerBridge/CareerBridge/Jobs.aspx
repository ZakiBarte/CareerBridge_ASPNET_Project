<%@ Page Title="Find Jobs" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Jobs.aspx.cs" Inherits="CareerBridge.Jobs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="page-head">
  <div class="container">
    <h1>Find a Job</h1>
    <p>Search open vacancies by keyword, category or city</p>
  </div>
</section>


<main class="container py-4 flex-grow-1">
  <div class="row g-4">

    <aside class="col-lg-3">
      <div class="sq-card p-3">
        <h2 class="h6 mb-3">Search filters</h2>
        <div class="mb-3">
          <asp:Label ID="lblKeyword" runat="server" Text="Keyword" AssociatedControlID="txtKeyword" CssClass="form-label"></asp:Label>
          <asp:TextBox ID="txtKeyword" runat="server" CssClass="form-control" placeholder="Job title or keyword"></asp:TextBox>
        </div>
        <div class="mb-3">
          <asp:Label ID="lblCategory" runat="server" Text="Category" AssociatedControlID="ddlCategory" CssClass="form-label"></asp:Label>
          <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select" AppendDataBoundItems="True" DataTextField="CategoryName" DataValueField="CategoryID"><asp:ListItem Text="All categories" Value=""></asp:ListItem></asp:DropDownList>
        </div>
        <div class="mb-3">
          <asp:Label ID="lblCity" runat="server" Text="City" AssociatedControlID="ddlCity" CssClass="form-label"></asp:Label>
          <asp:DropDownList ID="ddlCity" runat="server" CssClass="form-select">
            <asp:ListItem Text="All cities" Value=""></asp:ListItem><asp:ListItem>Hargeysa</asp:ListItem><asp:ListItem>Borama</asp:ListItem><asp:ListItem>Berbera</asp:ListItem><asp:ListItem>Burao</asp:ListItem><asp:ListItem>Erigavo</asp:ListItem><asp:ListItem>Las Anod</asp:ListItem><asp:ListItem>Gabiley</asp:ListItem>
          </asp:DropDownList>
        </div>
        <div class="d-grid gap-2">
          <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
          <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-outline-secondary" OnClick="btnClear_Click" />
        </div>
      </div>
    </aside>

    <section class="col-lg-9">
      <p class="text-muted mb-3"><asp:Label ID="lblResultCount" runat="server" Text="Open jobs"></asp:Label></p>

      <!-- Bind gvJobs to the search result. Fields: JobID, Title, CompanyName, CategoryName, City, Salary, Deadline -->
      <asp:GridView ID="gvJobs" runat="server" AutoGenerateColumns="False" DataKeyNames="JobID" AllowPaging="True" PageSize="6"
          ShowHeader="False" GridLines="None" CssClass="job-grid" PagerStyle-CssClass="gv-pager"
          OnPageIndexChanging="gvJobs_PageIndexChanging" OnRowCommand="gvJobs_RowCommand">
        <PagerSettings Mode="NumericFirstLast" FirstPageText="First" LastPageText="Last" />
        <Columns>
          <asp:TemplateField>
            <ItemTemplate>
<div class="sq-card job-card p-3">
  <div class="d-flex gap-3">
    <div class="co-logo generic">&#128188;</div>
    <div class="flex-grow-1">
      <div class="d-flex flex-wrap justify-content-between gap-2">
        <div>
          <h5 class="mb-0"><a href="JobDetails.aspx?id=<%# Eval("JobID") %>" class="text-decoration-none text-dark"><%# Eval("Title") %></a></h5>
          <div class="text-muted small"><%# Eval("CompanyName") %></div>
        </div>
        <div class="salary">$<%# Eval("Salary", "{0:N0}") %> <span class="text-muted fw-normal small">/ month</span></div>
      </div>
      <div class="my-2 small">
        <span class="badge text-bg-light border"><%# Eval("CategoryName") %></span>
        <span class="badge text-bg-light border">&#128205; <%# Eval("City") %></span>
        <span class="text-muted ms-1">Deadline: <%# Eval("Deadline", "{0:dd MMM yyyy}") %></span>
      </div>
      <asp:HyperLink ID="hlView" runat="server" NavigateUrl='<%# "~/JobDetails.aspx?id=" + Eval("JobID") %>' CssClass="btn btn-primary btn-sm">View details</asp:HyperLink>
      <asp:LinkButton ID="lbtnSave" runat="server" CommandName="SaveJob" CommandArgument='<%# Eval("JobID") %>' CausesValidation="False" CssClass="btn btn-outline-secondary btn-sm">&#9734; Save</asp:LinkButton>
    </div>
  </div>
</div>
            </ItemTemplate>
          </asp:TemplateField>
        </Columns>
        <EmptyDataTemplate>
          <div class="sq-card p-4 text-center text-muted">No jobs match your search.</div>
        </EmptyDataTemplate>
      </asp:GridView>
    </section>

  </div>
</main>

</asp:Content>
