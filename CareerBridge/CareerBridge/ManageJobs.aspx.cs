using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class ManageJobs : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.RequireRole("Employer", "Admin")) return;
            BindJobs();
        }

        private void BindJobs()
        {
            int? employerId = Auth.Role == "Employer" ? (int?)Auth.EmployerId : null;
            gvManageJobs.DataSource = DataStore.ManageJobRows(employerId);
            gvManageJobs.DataBind();
        }

        protected void gvManageJobs_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int jobId = Convert.ToInt32(e.CommandArgument);
            Job job = DataStore.GetJob(jobId);
            if (!DataStore.CanManage(job, Auth.Role, Auth.EmployerId)) return;

            if (e.CommandName == "CloseJob") job.Status = "Closed";
            else if (e.CommandName == "DeleteJob") DataStore.DeleteJob(jobId);

            BindJobs();
        }

    }
}
