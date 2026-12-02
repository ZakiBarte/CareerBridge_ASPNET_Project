using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    public partial class Categories : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.RequireRole("Admin")) return;
            if (!IsPostBack) BindCategories();
        }

        private void BindCategories()
        {
            gvCategories.DataSource = DataStore.CategoryAdminRows();
            gvCategories.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (!IsValid) return;

            string name = txtCategory.Text.Trim();
            if (DataStore.CategoryExists(name))
            {
                UI.Show(lblMessage, "This category already exists.", false);
                return;
            }

            DataStore.AddCategory(name);
            txtCategory.Text = "";
            UI.Show(lblMessage, "Category added.", true);
            BindCategories();
        }

        protected void gvCategories_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvCategories.EditIndex = e.NewEditIndex;
            BindCategories();
        }

        protected void gvCategories_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvCategories.EditIndex = -1;
            BindCategories();
        }

        protected void gvCategories_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(gvCategories.DataKeys[e.RowIndex].Value);
            string name = (e.NewValues["CategoryName"] ?? "").ToString().Trim();

            if (name == "")
            {
                UI.Show(lblMessage, "The category name cannot be empty.", false);
                e.Cancel = true;
                return;
            }
            if (DataStore.CategoryExists(name))
            {
                UI.Show(lblMessage, "This category already exists.", false);
                e.Cancel = true;
                return;
            }

            DataStore.RenameCategory(id, name);
            gvCategories.EditIndex = -1;
            UI.Show(lblMessage, "Category renamed.", true);
            BindCategories();
        }

        protected void gvCategories_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvCategories.DataKeys[e.RowIndex].Value);
            if (DataStore.CategoryJobCount(id) > 0)
            {
                UI.Show(lblMessage, "This category has jobs and cannot be deleted.", false);
                e.Cancel = true;
                return;
            }

            DataStore.DeleteCategory(id);
            UI.Show(lblMessage, "Category deleted.", true);
            BindCategories();
        }

    }
}
