using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class Login : Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            UserAccount user = DataStore.Login(txtEmail.Text.Trim(), txtPassword.Text);
            if (user == null)
            {
                UI.Show(lblMessage, "Wrong email or password.", false);
                return;
            }
            if (!user.IsActive)
            {
                UI.Show(lblMessage, "This account is deactivated. Please contact the administrator.", false);
                return;
            }

            Auth.SignIn(user);
            Response.Redirect("Dashboard.aspx");
        }

    }
}
