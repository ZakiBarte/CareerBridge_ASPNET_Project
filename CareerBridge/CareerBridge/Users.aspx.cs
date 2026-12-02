using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class Users : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.RequireRole("Admin")) return;
            if (!IsPostBack) BindUsers();
        }

        private void BindUsers()
        {
            gvUsers.DataSource = DataStore.UserRows(txtSearch.Text.Trim(), ddlRole.SelectedValue);
            gvUsers.DataBind();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindUsers();
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName != "ToggleUser") return;

            int id = Convert.ToInt32(e.CommandArgument);
            UserAccount u = DataStore.UserById(id);
            if (u == null || u.Role == "Admin")
            {
                UI.Show(lblMessage, "The administrator account cannot be changed here.", false);
            }
            else
            {
                DataStore.ToggleUser(id);
                UI.Show(lblMessage, u.IsActive ? "User activated." : "User deactivated.", true);
            }
            BindUsers();
        }

    }
}
