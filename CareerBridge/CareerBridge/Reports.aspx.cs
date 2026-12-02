using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class Reports : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.RequireRole("Admin")) return;
            if (IsPostBack) return;

            foreach (string month in DataStore.MonthNames())
            {
                ddlMonth.Items.Add(new ListItem(month, month));
            }
            BindReports();
        }

        private void BindReports()
        {
            gvJobsPerCategory.DataSource = DataStore.JobsPerCategoryRows();
            gvJobsPerCategory.DataBind();

            gvApplicationsPerJob.DataSource = DataStore.ApplicationsPerJobRows();
            gvApplicationsPerJob.DataBind();

            gvMonthlyActivity.DataSource = DataStore.MonthlyActivityRows(ddlMonth.SelectedValue);
            gvMonthlyActivity.DataBind();

            gvEmployerApproval.DataSource = DataStore.EmployerRows(null);
            gvEmployerApproval.DataBind();

            lblReportInfo.Text = "Generated on " + DateTime.Now.ToString("dd MMM yyyy HH:mm");
        }

        protected void btnShow_Click(object sender, EventArgs e)
        {
            BindReports();
        }

    }
}
