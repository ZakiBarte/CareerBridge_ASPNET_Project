using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class Dashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.IsLoggedIn)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            pnlSeeker.Visible = Auth.Role == "JobSeeker";
            pnlEmployer.Visible = Auth.Role == "Employer";
            pnlAdmin.Visible = Auth.Role == "Admin";

            if (pnlSeeker.Visible) ShowSeeker();
            if (pnlEmployer.Visible) ShowEmployer();
            if (pnlAdmin.Visible) ShowAdmin();
        }

        private void ShowSeeker()
        {
            int id = Auth.SeekerId;
            lblSeekerApplications.Text = DataStore.CountApplications(id, null).ToString();
            lblSeekerSaved.Text = DataStore.SavedJobRows(id).Count.ToString();
            lblSeekerShortlisted.Text = DataStore.CountApplications(id, "Shortlisted").ToString();
            lblSeekerHired.Text = DataStore.CountApplications(id, "Hired").ToString();

            gvSeekerRecent.DataSource = DataStore.SeekerApplicationRows(id).Take(5).ToList();
            gvSeekerRecent.DataBind();
        }

        private void ShowEmployer()
        {
            Employer emp = DataStore.EmployerById(Auth.EmployerId);
            string status = emp == null ? "Missing" : emp.ApprovalStatus;
            lblApprovalStatus.Text = status;
            lblApprovalStatus.CssClass = "badge " + UI.StatusBadge(status);

            int id = Auth.EmployerId;
            lblEmployerOpenJobs.Text = DataStore.CountOpenJobsOfEmployer(id).ToString();
            lblEmployerApplicants.Text = DataStore.CountEmployerApplications(id, null).ToString();
            lblEmployerShortlisted.Text = DataStore.CountEmployerApplications(id, "Shortlisted").ToString();
            lblEmployerHired.Text = DataStore.CountEmployerApplications(id, "Hired").ToString();

            gvEmployerRecent.DataSource = DataStore.EmployerApplicantRows(id).Take(5).ToList();
            gvEmployerRecent.DataBind();
        }

        private void ShowAdmin()
        {
            lblAdminPendingEmployers.Text = DataStore.EmployerRows("Pending").Count.ToString();
            lblAdminUsers.Text = DataStore.Users.Count.ToString();
            lblAdminOpenJobs.Text = DataStore.OpenJobCount().ToString();
            lblAdminApplications.Text = DataStore.Applications.Count.ToString();
        }

    }
}
