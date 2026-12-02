using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class Employers : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.RequireRole("Admin")) return;
            if (!IsPostBack) BindEmployers();
        }

        private void BindEmployers()
        {
            string status = ddlStatus.SelectedValue;
            gvEmployers.DataSource = DataStore.EmployerRows(status == "All" ? null : status);
            gvEmployers.DataBind();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            BindEmployers();
        }

        protected void gvEmployers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "ApproveEmployer") DataStore.SetEmployerStatus(id, "Approved");
            else if (e.CommandName == "RejectEmployer") DataStore.SetEmployerStatus(id, "Rejected");
            BindEmployers();
        }

    }
}
