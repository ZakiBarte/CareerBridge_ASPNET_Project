<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyProfile.aspx.cs" Inherits="CareerBridge.MyProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<section class="page-head">
  <div class="container">
    <h1>My Profile</h1>
    <p>Keep your information up to date</p>
  </div>
</section>


<main class="container py-4 flex-grow-1">
  <!-- Job seekers see pnlSeekerProfile, employers see pnlEmployerProfile. In C# hide the other Panel. -->

  <asp:Panel ID="pnlSeekerProfile" runat="server" CssClass="mb-5">
    <div class="row g-4">
      <div class="col-lg-8">
        <div class="sq-card p-4">
          <h2 class="h5 mb-4">Job Seeker profile</h2>
          <div class="row g-3">
            <div class="col-md-6">
              <asp:Label ID="lblSeekerName" runat="server" Text="Full name" AssociatedControlID="txtSeekerName" CssClass="form-label"></asp:Label>
              <asp:TextBox ID="txtSeekerName" runat="server" CssClass="form-control" MaxLength="100"></asp:TextBox>
              <asp:RequiredFieldValidator ID="rfvSeekerName" runat="server" ControlToValidate="txtSeekerName" ErrorMessage="Full name is required." CssClass="field-error" Display="Dynamic" ValidationGroup="Seeker"></asp:RequiredFieldValidator>
            </div>
            <div class="col-md-6">
              <asp:Label ID="lblSeekerEmail" runat="server" Text="Email" AssociatedControlID="txtSeekerEmail" CssClass="form-label"></asp:Label>
              <asp:TextBox ID="txtSeekerEmail" runat="server" CssClass="form-control" ReadOnly="True"></asp:TextBox>
            </div>
            <div class="col-md-6">
              <asp:Label ID="lblSeekerPhone" runat="server" Text="Phone" AssociatedControlID="txtSeekerPhone" CssClass="form-label"></asp:Label>
              <asp:TextBox ID="txtSeekerPhone" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
              <asp:RegularExpressionValidator ID="revSeekerPhone" runat="server" ControlToValidate="txtSeekerPhone" ErrorMessage="Phone must contain 7 to 15 digits." ValidationExpression="^\+?[0-9]{7,15}$" CssClass="field-error" Display="Dynamic" ValidationGroup="Seeker"></asp:RegularExpressionValidator>
            </div>
            <div class="col-md-6">
              <asp:Label ID="lblSeekerCity" runat="server" Text="City" AssociatedControlID="ddlSeekerCity" CssClass="form-label"></asp:Label>
              <asp:DropDownList ID="ddlSeekerCity" runat="server" CssClass="form-select">
                <asp:ListItem Text="-- Select city --" Value=""></asp:ListItem><asp:ListItem>Hargeysa</asp:ListItem><asp:ListItem>Borama</asp:ListItem><asp:ListItem>Berbera</asp:ListItem><asp:ListItem>Burao</asp:ListItem><asp:ListItem>Erigavo</asp:ListItem><asp:ListItem>Las Anod</asp:ListItem><asp:ListItem>Gabiley</asp:ListItem>
              </asp:DropDownList>
            </div>
            <div class="col-12">
              <asp:Label ID="lblEducation" runat="server" Text="Education" AssociatedControlID="txtEducation" CssClass="form-label"></asp:Label>
              <asp:TextBox ID="txtEducation" runat="server" CssClass="form-control" MaxLength="100"></asp:TextBox>
            </div>
            <div class="col-12">
              <asp:Label ID="lblSkills" runat="server" Text="Skills" AssociatedControlID="txtSkills" CssClass="form-label"></asp:Label>
              <asp:TextBox ID="txtSkills" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" MaxLength="300"></asp:TextBox>
            </div>
            <div class="col-12">
              <asp:Label ID="lblCV" runat="server" Text="Upload CV (PDF)" AssociatedControlID="fuCV" CssClass="form-label"></asp:Label>
              <asp:FileUpload ID="fuCV" runat="server" CssClass="form-control" accept=".pdf,application/pdf" />
              <asp:RegularExpressionValidator ID="revCV" runat="server" ControlToValidate="fuCV" ErrorMessage="Only PDF files are allowed." ValidationExpression="^.+\.(pdf|PDF)$" CssClass="field-error" Display="Dynamic" ValidationGroup="Seeker"></asp:RegularExpressionValidator>
              <div class="form-text">Only PDF files, maximum 2 MB. A new file replaces the old CV.</div>
            </div>
          </div>
          <asp:Label ID="lblSeekerMessage" runat="server" CssClass="d-block small mt-3"></asp:Label>
          <div class="mt-3"><asp:Button ID="btnSaveSeeker" runat="server" Text="Save profile" CssClass="btn btn-primary px-4" ValidationGroup="Seeker" OnClick="btnSaveSeeker_Click" /></div>
        </div>
      </div>
      <div class="col-lg-4">
        <div class="sq-card p-4">
          <h2 class="h6">Current CV</h2>
          <asp:Label ID="lblCurrentCV" runat="server" Text="No CV uploaded yet." CssClass="d-block small text-muted mb-2"></asp:Label>
          <asp:LinkButton ID="lbtnDownloadCV" runat="server" CssClass="btn btn-outline-primary btn-sm" CausesValidation="False" OnClick="lbtnDownloadCV_Click">Download CV</asp:LinkButton>
        </div>
      </div>
    </div>
  </asp:Panel>

  <asp:Panel ID="pnlEmployerProfile" runat="server">
    <div class="row g-4">
      <div class="col-lg-8">
        <div class="sq-card p-4">
          <h2 class="h5 mb-4">Employer company profile</h2>
          <div class="row g-3">
            <div class="col-12">
              <asp:Label ID="lblCompanyName" runat="server" Text="Company name" AssociatedControlID="txtCompanyName" CssClass="form-label"></asp:Label>
              <asp:TextBox ID="txtCompanyName" runat="server" CssClass="form-control" MaxLength="100"></asp:TextBox>
              <asp:RequiredFieldValidator ID="rfvCompanyName" runat="server" ControlToValidate="txtCompanyName" ErrorMessage="Company name is required." CssClass="field-error" Display="Dynamic" ValidationGroup="Employer"></asp:RequiredFieldValidator>
            </div>
            <div class="col-md-6">
              <asp:Label ID="lblCompanyPhone" runat="server" Text="Phone" AssociatedControlID="txtCompanyPhone" CssClass="form-label"></asp:Label>
              <asp:TextBox ID="txtCompanyPhone" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
              <asp:RegularExpressionValidator ID="revCompanyPhone" runat="server" ControlToValidate="txtCompanyPhone" ErrorMessage="Phone must contain 7 to 15 digits." ValidationExpression="^\+?[0-9]{7,15}$" CssClass="field-error" Display="Dynamic" ValidationGroup="Employer"></asp:RegularExpressionValidator>
            </div>
            <div class="col-md-6">
              <asp:Label ID="lblCompanyAddress" runat="server" Text="Address" AssociatedControlID="txtCompanyAddress" CssClass="form-label"></asp:Label>
              <asp:TextBox ID="txtCompanyAddress" runat="server" CssClass="form-control" MaxLength="200"></asp:TextBox>
            </div>
            <div class="col-12">
              <asp:Label ID="lblCompanyDescription" runat="server" Text="Company description" AssociatedControlID="txtCompanyDescription" CssClass="form-label"></asp:Label>
              <asp:TextBox ID="txtCompanyDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" MaxLength="500"></asp:TextBox>
            </div>
          </div>
          <asp:Label ID="lblCompanyMessage" runat="server" CssClass="d-block small mt-3"></asp:Label>
          <div class="mt-3"><asp:Button ID="btnSaveCompany" runat="server" Text="Save company profile" CssClass="btn btn-primary px-4" ValidationGroup="Employer" OnClick="btnSaveCompany_Click" /></div>
        </div>
      </div>
      <div class="col-lg-4">
        <div class="sq-card p-4">
          <h2 class="h6">Approval status</h2>
          <p class="mb-2"><asp:Label ID="lblCompanyApproval" runat="server" Text="Pending" CssClass="badge bg-warning text-dark"></asp:Label></p>
          <p class="small text-muted mb-0">Only the administrator can change this status. You can post jobs after the account is approved.</p>
        </div>
      </div>
    </div>
  </asp:Panel>
</main>

</asp:Content>
