using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class Register : Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            string role = ddlRole.SelectedValue;
            string email = txtEmail.Text.Trim();

            if (txtPassword.Text.Length < 6)
            {
                UI.Show(lblMessage, "The password must be at least 6 characters.", false);
                return;
            }
            if (DataStore.FindUserByEmail(email) != null)
            {
                UI.Show(lblMessage, "This email is already registered.", false);
                return;
            }
            if (role == "Employer" && txtCompany.Text.Trim() == "")
            {
                UI.Show(lblMessage, "Please enter the company name.", false);
                return;
            }

            UserAccount user = DataStore.AddUser(txtFullName.Text.Trim(), email, txtPassword.Text, role);
            if (role == "JobSeeker") DataStore.AddSeeker(user.UserID);
            else DataStore.AddEmployer(user.UserID, txtCompany.Text.Trim(), email);

            UI.Show(lblMessage, role == "Employer"
                ? "Account created. It stays Pending until the administrator approves it."
                : "Account created. You can now login.", true);
            ClearForm();
        }

        private void ClearForm()
        {
            txtFullName.Text = "";
            txtEmail.Text = "";
            txtCompany.Text = "";
            txtPassword.Text = "";
            txtConfirm.Text = "";
            ddlRole.SelectedIndex = 0;
        }

    }
}
