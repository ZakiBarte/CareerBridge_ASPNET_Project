using System;
using System.Web;
using System.Web.UI.WebControls;

namespace CareerBridge
{
    // Login state. It is kept in Session, so the server remembers each visitor.
    public static class Auth
    {
        public static bool IsLoggedIn { get { return Role != null; } }
        public static string Role { get { return HttpContext.Current.Session["UserRole"] as string; } }
        public static string Name { get { return HttpContext.Current.Session["UserName"] as string; } }
        public static int UserId { get { return IdFromSession("UserID"); } }
        public static int SeekerId { get { return IdFromSession("SeekerID"); } }
        public static int EmployerId { get { return IdFromSession("EmployerID"); } }

        private static int IdFromSession(string key)
        {
            object value = HttpContext.Current.Session[key];
            return value == null ? 0 : (int)value;
        }

        public static void SignIn(UserAccount user)
        {
            var session = HttpContext.Current.Session;
            session["UserID"] = user.UserID;
            session["UserRole"] = user.Role;
            session["UserName"] = user.FullName;
            JobSeeker seeker = DataStore.SeekerByUser(user.UserID);
            if (seeker != null) session["SeekerID"] = seeker.SeekerID;
            Employer employer = DataStore.EmployerByUser(user.UserID);
            if (employer != null) session["EmployerID"] = employer.EmployerID;
        }

        public static void SignOut()
        {
            HttpContext.Current.Session.Clear();
            HttpContext.Current.Session.Abandon();
        }

        // Returns true only when the visitor is logged in and has one of the roles.
        // Otherwise the visitor is sent to Login.aspx or AccessDenied.aspx.
        public static bool RequireRole(params string[] roles)
        {
            if (!IsLoggedIn)
            {
                HttpContext.Current.Response.Redirect("Login.aspx", false);
                return false;
            }
            if (Array.IndexOf(roles, Role) < 0)
            {
                HttpContext.Current.Response.Redirect("AccessDenied.aspx", false);
                return false;
            }
            return true;
        }
    }

    // Small helpers used by many pages.
    public static class UI
    {
        public static void Show(Label label, string text, bool success)
        {
            label.Text = text;
            label.CssClass = (success ? "text-success" : "text-danger") + " small d-block mb-2";
        }

        public static void ShowPanel(Panel panel, Label label, string text, bool success)
        {
            panel.Visible = true;
            panel.CssClass = success ? "alert alert-success small mb-0" : "alert alert-warning small mb-0";
            label.Text = text;
        }

        public static void SelectValue(DropDownList list, string value)
        {
            if (string.IsNullOrEmpty(value)) return;
            ListItem item = list.Items.FindByValue(value);
            if (item == null) return;
            list.ClearSelection();
            item.Selected = true;
        }

        public static string StatusBadge(string status)
        {
            switch (status)
            {
                case "Approved": case "Open": case "Hired": case "Active": return "bg-success";
                case "Pending": return "bg-warning text-dark";
                case "Shortlisted": return "bg-info text-dark";
                case "Rejected": return "bg-danger";
                case "Closed": case "Inactive": return "bg-secondary";
                default: return "bg-light text-dark";
            }
        }

        // Sends a PDF stored in the website to the browser as a download.
        public static void SendPdf(string virtualPath, string fileName)
        {
            HttpResponse response = HttpContext.Current.Response;
            response.Clear();
            response.ContentType = "application/pdf";
            response.AddHeader("Content-Disposition", "attachment; filename=" + fileName);
            response.TransmitFile(HttpContext.Current.Server.MapPath(virtualPath));
            response.End();
        }
    }
}
