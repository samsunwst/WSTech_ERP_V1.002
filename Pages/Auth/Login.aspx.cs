using System;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using WhiteServices.ERP.Web.App_Code;

namespace WhiteServices.ERP.Web.Pages
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // If already authenticated, redirect to dashboard
            if (Context.User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Pages/Dashboard.aspx");
            }

            if (!IsPostBack)
            {
                // Check for "Remember Me" cookie
                HttpCookie rememberMeCookie = Request.Cookies["RememberMe"];
                if (rememberMeCookie != null && !string.IsNullOrEmpty(rememberMeCookie["Username"]))
                {
                    txtUsername.Text = rememberMeCookie["Username"];
                    chkRememberMe.Checked = true;
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;

            // Validate user credentials
            if (Membership.ValidateUser(username, password))
            {
                // Create authentication ticket
                FormsAuthentication.SetAuthCookie(username, chkRememberMe.Checked);

                // Get user roles and store in session
                string[] roles = Roles.GetRolesForUser(username);
                if (roles.Length > 0)
                {
                    Session["UserRole"] = roles[0]; // Primary role
                    Session["UserRoles"] = roles;
                }

                // Get user details from database and store in session
                LoadUserDetails(username);

                // Set "Remember Me" cookie if checked
                if (chkRememberMe.Checked)
                {
                    HttpCookie rememberMeCookie = new HttpCookie("RememberMe");
                    rememberMeCookie["Username"] = username;
                    rememberMeCookie.Expires = DateTime.Now.AddDays(30);
                    Response.Cookies.Add(rememberMeCookie);
                }
                else
                {
                    // Remove remember me cookie if unchecked
                    HttpCookie removeCookie = new HttpCookie("RememberMe");
                    removeCookie.Expires = DateTime.Now.AddDays(-1);
                    Response.Cookies.Add(removeCookie);
                }

                // Redirect to the originally requested page or default dashboard
                string returnUrl = Request.QueryString["ReturnUrl"];
                if (!string.IsNullOrEmpty(returnUrl) && FormsAuthentication.IsValidReturnUrl(returnUrl))
                {
                    Response.Redirect(returnUrl);
                }
                else
                {
                    Response.Redirect("~/Pages/Dashboard.aspx");
                }
            }
            else
            {
                // Show error message
                pnlMessage.Controls.Clear();
                pnlMessage.Controls.Add(new LiteralControl(@"
                    <div class='alert alert-danger alert-dismissible fade show' role='alert'>
                        <i class='fas fa-exclamation-circle me-2'></i> Invalid username or password. Please try again.
                        <button type='button' class='btn-close' data-bs-dismiss='alert' aria-label='Close'></button>
                    </div>"));
            }
        }

        private void LoadUserDetails(string username)
        {
            try
            {
                // Get user details from database
                var userData = DBHelper.GetById("Users", GetCurrentUserID(username));
                
                if (userData.Rows.Count > 0)
                {
                    Session["UserID"] = userData.Rows[0]["UserID"];
                    Session["UserName"] = userData.Rows[0]["Username"].ToString();
                    Session["UserEmail"] = userData.Rows[0]["Email"].ToString();
                    
                    // You can add more user details as needed
                }
            }
            catch
            {
                // Log error but don't fail login
            }
        }

        private int GetCurrentUserID(string username)
        {
            try
            {
                object result = DBHelper.ExecuteScalar("SELECT UserID FROM Users WHERE Username = @Username AND IsDeleted = 0", 
                    new System.Data.SqlClient.SqlParameter("@Username", username));
                
                if (result != null && result != DBNull.Value)
                {
                    return Convert.ToInt32(result);
                }
            }
            catch
            {
                // Log error
            }
            
            return 0;
        }
    }
}
