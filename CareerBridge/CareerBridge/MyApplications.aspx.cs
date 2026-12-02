using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class MyApplications : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.RequireRole("JobSeeker")) return;

            int id = Auth.SeekerId;
            lblTotalApps.Text = DataStore.CountApplications(id, null).ToString();
            lblPendingApps.Text = DataStore.CountApplications(id, "Pending").ToString();
            lblShortlistedApps.Text = DataStore.CountApplications(id, "Shortlisted").ToString();
            lblHiredApps.Text = DataStore.CountApplications(id, "Hired").ToString();

            gvMyApplications.DataSource = DataStore.SeekerApplicationRows(id);
            gvMyApplications.DataBind();
        }

    }
}
