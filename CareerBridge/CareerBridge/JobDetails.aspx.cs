using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class JobDetails : Page
    {
        private Job job;

        protected void Page_Load(object sender, EventArgs e)
        {
            int id;
            int.TryParse(Request.QueryString["id"], out id);
            job = DataStore.GetJob(id);
            if (job == null)
            {
                Response.Redirect("Jobs.aspx");
                return;
            }
            if (IsPostBack) return;

            bool open = DataStore.IsOpen(job);
            lblTitle.Text = job.Title;
            lblCompany.Text = DataStore.CompanyName(job.EmployerID);
            lblCategory.Text = DataStore.CategoryName(job.CategoryID);
            lblCity.Text = job.City;
            lblStatus.Text = open ? "Open" : "Closed";
            lblStatus.CssClass = "badge " + UI.StatusBadge(open ? "Open" : "Closed");
            lblDescription.Text = Server.HtmlEncode(job.Description);
            lblSalary.Text = job.Salary.HasValue ? job.Salary.Value.ToString("N0") : "Not stated";
            lblPostedDate.Text = job.PostedDate.ToString("dd MMM yyyy");
            lblDeadline.Text = job.Deadline.ToString("dd MMM yyyy");
            btnApply.Enabled = open;
            btnSave.Enabled = open;
        }

        protected void btnApply_Click(object sender, EventArgs e)
        {
            if (!Auth.IsLoggedIn)
            {
                ShowMessage("Please login as a job seeker to apply.", false);
                return;
            }
            if (Auth.Role != "JobSeeker")
            {
                ShowMessage("Only job seekers can apply for jobs.", false);
                return;
            }

            JobSeeker seeker = DataStore.SeekerById(Auth.SeekerId);
            if (seeker == null || string.IsNullOrEmpty(seeker.CVPath))
            {
                ShowMessage("Please upload your CV (PDF) in My Profile before you apply.", false);
                return;
            }
            if (DataStore.HasApplied(job.JobID, Auth.SeekerId))
            {
                ShowMessage("You have already applied for this job.", false);
                return;
            }

            DataStore.AddApplication(job.JobID, Auth.SeekerId);
            ShowMessage("Application sent. Its status is Pending. You can follow it in My Applications.", true);
            btnApply.Enabled = false;
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Auth.Role != "JobSeeker")
            {
                ShowMessage("Please login as a job seeker to save jobs.", false);
                return;
            }

            bool saved = DataStore.SaveJob(Auth.SeekerId, job.JobID);
            ShowMessage(saved ? "Job saved to your list." : "This job is already in your saved list.", saved);
        }

        private void ShowMessage(string text, bool success)
        {
            UI.ShowPanel(pnlMessage, lblMessage, text, success);
        }

    }
}
