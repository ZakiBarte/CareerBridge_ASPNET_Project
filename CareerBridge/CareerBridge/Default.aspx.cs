using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            ddlCategory.DataSource = DataStore.Categories;
            ddlCategory.DataBind();

            lblOpenJobs.Text = DataStore.OpenJobCount().ToString();
            lblEmployers.Text = DataStore.EmployerRows("Approved").Count.ToString();
            lblJobSeekers.Text = DataStore.Seekers.Count.ToString();
            lblCategoryCount.Text = DataStore.Categories.Count.ToString();

            rptCategories.DataSource = DataStore.CategoryRows();
            rptCategories.DataBind();

            rptLatestJobs.DataSource = DataStore.SearchJobs("", null, "").Take(4).ToList();
            rptLatestJobs.DataBind();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string url = "Jobs.aspx?keyword=" + Server.UrlEncode(txtKeyword.Text.Trim())
                       + "&category=" + ddlCategory.SelectedValue
                       + "&city=" + Server.UrlEncode(ddlCity.SelectedValue);
            Response.Redirect(url);
        }

    }
}
