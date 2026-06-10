using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WhiteServices.ERP.Web.App_Code
{
    /// <summary>
    /// Base class for all pages to provide common functionality
    /// </summary>
    public class BasePage : System.Web.UI.Page
    {
        protected override void OnLoad(EventArgs e)
        {
            base.OnLoad(e);
            
            // Check authentication
            if (!IsAuthenticated())
            {
                // Allow login and logout pages
                string currentPage = Request.Path.ToLower();
                if (!currentPage.Contains("login.aspx") && !currentPage.Contains("logout.aspx"))
                {
                    Response.Redirect("~/Pages/Auth/Login.aspx");
                }
            }
        }

        protected bool IsAuthenticated()
        {
            return Context.User.Identity.IsAuthenticated || Session["UserID"] != null;
        }

        protected int GetCurrentUserID()
        {
            if (Session["UserID"] != null)
            {
                return Convert.ToInt32(Session["UserID"]);
            }
            return 0;
        }

        protected string GetCurrentUserName()
        {
            if (Session["UserName"] != null)
            {
                return Session["UserName"].ToString();
            }
            return Context.User.Identity.Name;
        }

        protected string GetCurrentUserRole()
        {
            if (Session["UserRole"] != null)
            {
                return Session["UserRole"].ToString();
            }
            return "User";
        }

        protected bool HasPermission(string permissionName)
        {
            // Implement role-based permission checking
            string userRole = GetCurrentUserRole();
            
            // Admin has all permissions
            if (userRole == "Admin")
            {
                return true;
            }

            // Check permission from session or database
            List<string> userPermissions = Session["UserPermissions"] as List<string>;
            if (userPermissions != null && userPermissions.Contains(permissionName))
            {
                return true;
            }

            return false;
        }

        protected void ShowMessage(string message, MessageType type = MessageType.Info)
        {
            string cssClass = "alert-info";
            switch (type)
            {
                case MessageType.Success:
                    cssClass = "alert-success";
                    break;
                case MessageType.Error:
                    cssClass = "alert-danger";
                    break;
                case MessageType.Warning:
                    cssClass = "alert-warning";
                    break;
            }

            string script = $@"
                <div class='alert {cssClass} alert-dismissible fade show' role='alert'>
                    {message}
                    <button type='button' class='btn-close' data-bs-dismiss='alert' aria-label='Close'></button>
                </div>";

            // Add message to page
            var placeholder = FindControl("MessagePlaceholder") as System.Web.UI.WebControls.PlaceHolder;
            if (placeholder != null)
            {
                var literal = new System.Web.UI.WebControls.Literal { Text = script };
                placeholder.Controls.Add(literal);
            }
        }

        protected void RedirectToAccessDenied()
        {
            Response.Redirect("~/Pages/Auth/AccessDenied.aspx");
        }

        protected enum MessageType
        {
            Info,
            Success,
            Error,
            Warning
        }
    }
}
