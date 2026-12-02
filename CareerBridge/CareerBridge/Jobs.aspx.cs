using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class Jobs : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            ddlCategory.DataSource = DataStore.Categories;
            ddlCategory.DataBind();

            // The Home page search sends its values in the address, for example Jobs.aspx?keyword=web
            txtKeyword.Text = Request.QueryString["keyword"] ?? "";
            UI.SelectValue(ddlCategory, Request.QueryString["category"]);
            UI.SelectValue(ddlCity, Request.QueryString["city"]);
            BindJobs();
        }

        private void BindJobs()
        {
            int catId;
            int? categoryId = int.TryParse(ddlCategory.SelectedValue, out catId) ? (int?)catId : null;
            List<object> jobs = DataStore.SearchJobs(txtKeyword.Text.Trim(), categoryId, ddlCity.SelectedValue);
            gvJobs.DataSource = jobs;
            gvJobs.DataBind();
            lblResultCount.Text = "Showing " + jobs.Count + " open job(s)";
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            gvJobs.PageIndex = 0;
            BindJobs();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtKeyword.Text = "";
            ddlCategory.SelectedIndex = 0;
            ddlCity.SelectedIndex = 0;
            gvJobs.PageIndex = 0;
            BindJobs();
        }

        protected void gvJobs_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvJobs.PageIndex = e.NewPageIndex;
            BindJobs();
        }

        protected void gvJobs_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName != "SaveJob") return;

            if (Auth.Role != "JobSeeker")
            {
                BindJobs();
                lblResultCount.Text = "Please login as a job seeker to save jobs. " + lblResultCount.Text;
                return;
            }

            bool saved = DataStore.SaveJob(Auth.SeekerId, Convert.ToInt32(e.CommandArgument));
            BindJobs();
            lblResultCount.Text = (saved ? "Job saved. " : "This job is already in your saved list. ") + lblResultCount.Text;
        }

    }
}
