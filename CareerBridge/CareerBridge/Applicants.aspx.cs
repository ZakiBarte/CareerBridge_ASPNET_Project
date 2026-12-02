using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class Applicants : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.RequireRole("Employer", "Admin")) return;
            if (IsPostBack) return;

            ddlJob.DataSource = DataStore.JobPickerRows(Auth.Role == "Employer" ? (int?)Auth.EmployerId : null);
            ddlJob.DataBind();
            UI.SelectValue(ddlJob, Request.QueryString["job"]);
            BindApplicants();
        }

        private void BindApplicants()
        {
            int jobId;
            int.TryParse(ddlJob.SelectedValue, out jobId);
            Job job = DataStore.GetJob(jobId);

            if (job == null || !DataStore.CanManage(job, Auth.Role, Auth.EmployerId))
            {
                lblJobTitle.Text = "(no job selected)";
                gvApplicants.DataSource = new List<object>();
            }
            else
            {
                lblJobTitle.Text = job.Title;
                gvApplicants.DataSource = DataStore.ApplicantRows(jobId);
            }
            gvApplicants.DataBind();
        }

        protected void btnShow_Click(object sender, EventArgs e)
        {
            BindApplicants();
        }

        protected void gvApplicants_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int appId = Convert.ToInt32(e.CommandArgument);
            JobApplication app = DataStore.GetApplication(appId);
            if (app == null) return;

            Job job = DataStore.GetJob(app.JobID);
            if (!DataStore.CanManage(job, Auth.Role, Auth.EmployerId)) return; // not one of your jobs

            if (e.CommandName == "DownloadCV")
            {
                JobSeeker s = DataStore.SeekerById(app.SeekerID);
                if (s == null || string.IsNullOrEmpty(s.CVPath))
                {
                    UI.Show(lblMessage, "This applicant has no CV.", false);
                    return;
                }
                UI.SendPdf(s.CVPath, "CV_" + app.ApplicationID + ".pdf");
            }
            else if (e.CommandName == "SaveStatus")
            {
                GridViewRow row = (GridViewRow)((Control)e.CommandSource).NamingContainer;
                DropDownList ddl = (DropDownList)row.FindControl("ddlStatus");
                DataStore.SetApplicationStatus(appId, ddl.SelectedValue);
                UI.Show(lblMessage, "Status saved.", true);
                BindApplicants();
            }
        }

    }
}
