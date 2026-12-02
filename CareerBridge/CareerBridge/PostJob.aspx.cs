using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class PostJob : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.RequireRole("Employer")) return;

            // A Pending employer may not post jobs (SRS FR-04).
            Employer emp = DataStore.EmployerById(Auth.EmployerId);
            if (emp == null || emp.ApprovalStatus != "Approved")
            {
                UI.ShowPanel(pnlMessage, lblMessage, "Your company account is " +
                    (emp == null ? "missing" : emp.ApprovalStatus) +
                    ". You can post jobs after the administrator approves it.", false);
                btnSubmit.Enabled = false;
                return;
            }
            if (IsPostBack) return;

            ddlCategory.DataSource = DataStore.Categories;
            ddlCategory.DataBind();

            // Edit mode: PostJob.aspx?id=5 loads one of the employer's own jobs.
            int id;
            if (int.TryParse(Request.QueryString["id"], out id))
            {
                Job job = DataStore.GetJob(id);
                if (job != null && job.EmployerID == Auth.EmployerId)
                {
                    ViewState["EditJobId"] = job.JobID;
                    txtTitle.Text = job.Title;
                    UI.SelectValue(ddlCategory, job.CategoryID.ToString());
                    UI.SelectValue(ddlCity, job.City);
                    txtSalary.Text = job.Salary.HasValue ? job.Salary.Value.ToString() : "";
                    txtDeadline.Text = job.Deadline.ToString("yyyy-MM-dd");
                    txtDescription.Text = job.Description;
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            Employer emp = DataStore.EmployerById(Auth.EmployerId);
            if (emp == null || emp.ApprovalStatus != "Approved") return;

            DateTime deadline;
            if (!DateTime.TryParse(txtDeadline.Text, out deadline) || deadline.Date < DateTime.Today)
            {
                UI.ShowPanel(pnlMessage, lblMessage, "The deadline must be today or a future date.", false);
                return;
            }

            decimal? salaryValue = null;
            if (txtSalary.Text.Trim() != "")
            {
                decimal salary;
                if (!decimal.TryParse(txtSalary.Text.Trim(), out salary) || salary < 0)
                {
                    UI.ShowPanel(pnlMessage, lblMessage, "The salary must be a positive number.", false);
                    return;
                }
                salaryValue = salary;
            }

            int? editId = ViewState["EditJobId"] as int?;
            Job job = editId.HasValue ? DataStore.GetJob(editId.Value) : DataStore.NewJob(Auth.EmployerId);
            if (job == null) return;

            job.Title = txtTitle.Text.Trim();
            job.CategoryID = int.Parse(ddlCategory.SelectedValue);
            job.City = ddlCity.SelectedValue;
            job.Salary = salaryValue;
            job.Deadline = deadline;
            job.Description = txtDescription.Text.Trim();
            if (!editId.HasValue) DataStore.Jobs.Add(job);

            Response.Redirect("ManageJobs.aspx");
        }

    }
}
