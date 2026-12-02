using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class MyProfile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.RequireRole("JobSeeker", "Employer")) return;

            pnlSeekerProfile.Visible = Auth.Role == "JobSeeker";
            pnlEmployerProfile.Visible = Auth.Role == "Employer";
            if (IsPostBack) return;

            if (pnlSeekerProfile.Visible) LoadSeeker();
            else LoadEmployer();
        }

        private void LoadSeeker()
        {
            JobSeeker s = DataStore.SeekerById(Auth.SeekerId);
            UserAccount u = DataStore.UserById(Auth.UserId);
            if (s == null || u == null) return;

            txtSeekerName.Text = u.FullName;
            txtSeekerEmail.Text = u.Email;
            txtSeekerPhone.Text = s.Phone;
            txtEducation.Text = s.Education;
            txtSkills.Text = s.Skills;
            UI.SelectValue(ddlSeekerCity, s.City);
            lblCurrentCV.Text = string.IsNullOrEmpty(s.CVPath) ? "No CV uploaded yet." : "A PDF CV is uploaded.";
        }

        private void LoadEmployer()
        {
            Employer emp = DataStore.EmployerById(Auth.EmployerId);
            if (emp == null) return;

            txtCompanyName.Text = emp.CompanyName;
            txtCompanyPhone.Text = emp.Phone;
            txtCompanyAddress.Text = emp.Address;
            txtCompanyDescription.Text = emp.Description;
            lblCompanyApproval.Text = emp.ApprovalStatus;
            lblCompanyApproval.CssClass = "badge " + UI.StatusBadge(emp.ApprovalStatus);
        }

        protected void btnSaveSeeker_Click(object sender, EventArgs e)
        {
            Validate("Seeker");
            if (!IsValid) return;

            JobSeeker s = DataStore.SeekerById(Auth.SeekerId);
            UserAccount u = DataStore.UserById(Auth.UserId);
            if (s == null || u == null) return;

            if (fuCV.HasFile)
            {
                string ext = Path.GetExtension(fuCV.FileName).ToLower();
                if (ext != ".pdf")
                {
                    UI.Show(lblSeekerMessage, "Only PDF files are allowed.", false);
                    return;
                }
                if (fuCV.PostedFile.ContentLength > 2 * 1024 * 1024)
                {
                    UI.Show(lblSeekerMessage, "The CV is larger than 2 MB.", false);
                    return;
                }

                string folder = Server.MapPath("~/App_Data/CVs");
                Directory.CreateDirectory(folder);
                string fileName = Guid.NewGuid().ToString("N") + ".pdf"; // random name, as the SRS asks
                fuCV.SaveAs(Path.Combine(folder, fileName));
                s.CVPath = "~/App_Data/CVs/" + fileName;
            }

            u.FullName = txtSeekerName.Text.Trim();
            s.Phone = txtSeekerPhone.Text.Trim();
            s.City = ddlSeekerCity.SelectedValue;
            s.Education = txtEducation.Text.Trim();
            s.Skills = txtSkills.Text.Trim();
            Session["UserName"] = u.FullName;

            lblCurrentCV.Text = string.IsNullOrEmpty(s.CVPath) ? "No CV uploaded yet." : "A PDF CV is uploaded.";
            UI.Show(lblSeekerMessage, "Profile saved.", true);
        }

        protected void lbtnDownloadCV_Click(object sender, EventArgs e)
        {
            JobSeeker s = DataStore.SeekerById(Auth.SeekerId);
            if (s == null || string.IsNullOrEmpty(s.CVPath))
            {
                UI.Show(lblSeekerMessage, "There is no CV to download.", false);
                return;
            }
            UI.SendPdf(s.CVPath, "MyCV.pdf");
        }

        protected void btnSaveCompany_Click(object sender, EventArgs e)
        {
            Validate("Employer");
            if (!IsValid) return;

            Employer emp = DataStore.EmployerById(Auth.EmployerId);
            if (emp == null) return;

            emp.CompanyName = txtCompanyName.Text.Trim();
            emp.Phone = txtCompanyPhone.Text.Trim();
            emp.Address = txtCompanyAddress.Text.Trim();
            emp.Description = txtCompanyDescription.Text.Trim();
            UI.Show(lblCompanyMessage, "Company profile saved.", true);
        }

    }
}
