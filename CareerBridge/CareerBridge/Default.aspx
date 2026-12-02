<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CareerBridge.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="hero">
  <div class="container">
    <div class="row justify-content-center text-center">
      <div class="col-lg-9">
        <h1 class="display-4 mb-3">Find the job that fits you</h1>
        <p class="lead mb-4">CareerBridge brings employers and job seekers together. Search vacancies, upload your CV and apply online in a few minutes.</p>
        <div class="search-box text-start">
          <div class="row g-2">
            <div class="col-md-4">
              <asp:TextBox ID="txtKeyword" runat="server" CssClass="form-control form-control-lg" placeholder="Job title or keyword"></asp:TextBox>
            </div>
            <div class="col-md-3">
              <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select form-select-lg" AppendDataBoundItems="True" DataTextField="CategoryName" DataValueField="CategoryID"><asp:ListItem Text="All categories" Value=""></asp:ListItem></asp:DropDownList>
            </div>
            <div class="col-md-3">
              <asp:DropDownList ID="ddlCity" runat="server" CssClass="form-select form-select-lg">
                <asp:ListItem Text="All cities" Value=""></asp:ListItem><asp:ListItem>Hargeysa</asp:ListItem><asp:ListItem>Borama</asp:ListItem><asp:ListItem>Berbera</asp:ListItem><asp:ListItem>Burao</asp:ListItem><asp:ListItem>Erigavo</asp:ListItem><asp:ListItem>Las Anod</asp:ListItem><asp:ListItem>Gabiley</asp:ListItem>
              </asp:DropDownList>
            </div>
            <div class="col-md-2 d-grid">
              <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary btn-lg" OnClick="btnSearch_Click" />
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<main>
  <section class="container py-5">
    <div class="row g-3 text-center">
      <div class="col-6 col-md-3"><div class="sq-card stat-card p-3 text-start"><div class="num"><asp:Label ID="lblOpenJobs" runat="server" Text="0"></asp:Label></div><div class="text-muted">Open jobs</div></div></div>
      <div class="col-6 col-md-3"><div class="sq-card stat-card p-3 text-start"><div class="num"><asp:Label ID="lblEmployers" runat="server" Text="0"></asp:Label></div><div class="text-muted">Employers</div></div></div>
      <div class="col-6 col-md-3"><div class="sq-card stat-card p-3 text-start"><div class="num"><asp:Label ID="lblJobSeekers" runat="server" Text="0"></asp:Label></div><div class="text-muted">Job seekers</div></div></div>
      <div class="col-6 col-md-3"><div class="sq-card stat-card p-3 text-start"><div class="num"><asp:Label ID="lblCategoryCount" runat="server" Text="0"></asp:Label></div><div class="text-muted">Job categories</div></div></div>
    </div>
  </section>

  <section class="container pb-5">
    <h2 class="h3 mb-4">Browse by category</h2>
    <div class="row g-3">
      <!-- Bind rptCategories to the Categories table. Fields used: CategoryID, CategoryName, JobCount -->
      <asp:Repeater ID="rptCategories" runat="server">
        <ItemTemplate>
          <div class="col-6 col-md-3">
            <a class="sq-card cat-tile job-card" href="Jobs.aspx?category=<%# Eval("CategoryID") %>">
              <div class="fw-semibold mt-1"><%# Eval("CategoryName") %></div>
              <div class="text-muted small"><%# Eval("JobCount") %> open jobs</div>
            </a>
          </div>
        </ItemTemplate>
      </asp:Repeater>
    </div>
  </section>

  <section class="container pb-5">
    <div class="d-flex justify-content-between align-items-end mb-3">
      <h2 class="h3 mb-0">Latest jobs</h2>
      <a href="Jobs.aspx">See all jobs &rarr;</a>
    </div>
    <!-- Bind rptLatestJobs to the newest open jobs. Fields: JobID, Title, CompanyName, CategoryName, City, Salary, Deadline -->
    <asp:Repeater ID="rptLatestJobs" runat="server">
      <ItemTemplate>
        <div class="mb-3">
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
    </div>
  </div>
</div>
        </div>
      </ItemTemplate>
    </asp:Repeater>
  </section>

  <section class="bg-white border-top border-bottom py-5">
    <div class="container">
      <h2 class="h3 text-center mb-4">How it works</h2>
      <div class="row g-4 text-center">
        <div class="col-md-4"><div class="step-num">1</div><h5>Create an account</h5><p class="text-muted mb-0">Register as a job seeker or as an employer. Employer accounts are approved by the administrator.</p></div>
        <div class="col-md-4"><div class="step-num">2</div><h5>Search and apply</h5><p class="text-muted mb-0">Job seekers upload a PDF CV, search by keyword, category or city, and apply online.</p></div>
        <div class="col-md-4"><div class="step-num">3</div><h5>Follow the result</h5><p class="text-muted mb-0">Employers review applicants and set the status. Job seekers see it on their own page.</p></div>
      </div>
    </div>
  </section>

  <section class="container py-5">
    <div class="sq-card p-4 p-md-5 text-center" style="background:#e8f5f3">
      <h2 class="h3">Are you hiring?</h2>
      <p class="text-muted">Register your company, post your vacancies and receive applications online.</p>
      <a href="Register.aspx" class="btn btn-primary btn-lg">Register as an employer</a>
    </div>
  </section>
</main>

</asp:Content>
