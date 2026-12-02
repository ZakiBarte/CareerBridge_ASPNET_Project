using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class Site : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            lblYear.Text = DateTime.Now.Year.ToString();

            // Show the buttons and menus that belong to the logged-in role.
            lblUserName.Text = Auth.Name;
            phGuest.Visible = !Auth.IsLoggedIn;
            phUser.Visible = Auth.IsLoggedIn;
            phSeekerMenu.Visible = Auth.Role == "JobSeeker";
            phEmployerMenu.Visible = Auth.Role == "Employer";
            phAdminMenu.Visible = Auth.Role == "Admin";
        }

        protected void lbtnLogout_Click(object sender, EventArgs e)
        {
            Auth.SignOut();
            Response.Redirect("Default.aspx");
        }

    }
}
