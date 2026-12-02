using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class SavedJobs : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.RequireRole("JobSeeker")) return;
            BindSaved();
        }

        private void BindSaved()
        {
            List<object> rows = DataStore.SavedJobRows(Auth.SeekerId);
            rptSavedJobs.DataSource = rows;
            rptSavedJobs.DataBind();
            lblEmpty.Visible = rows.Count == 0;
        }

        protected void rptSavedJobs_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName != "RemoveSaved") return;
            DataStore.RemoveSaved(Convert.ToInt32(e.CommandArgument));
            BindSaved();
        }

    }
}
