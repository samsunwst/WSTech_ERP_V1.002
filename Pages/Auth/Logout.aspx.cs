using System;
using System.Web;
using System.Web.Security;
using System.Web.UI;

namespace WhiteServices.ERP.Web.Pages
{
    public partial class Logout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Sign out the user
            FormsAuthentication.SignOut();
            
            // Clear session
            Session.Clear();
            Session.Abandon();
            
            // Remove authentication cookie
            HttpCookie authCookie = new HttpCookie(FormsAuthentication.FormsCookieName);
            authCookie.Expires = DateTime.Now.AddDays(-1);
            Response.Cookies.Add(authCookie);
            
            // Remove remember me cookie if exists
            HttpCookie rememberMeCookie = new HttpCookie("RememberMe");
            rememberMeCookie.Expires = DateTime.Now.AddDays(-1);
            Response.Cookies.Add(rememberMeCookie);
            
            // Redirect to login page after a short delay (optional - can also use JavaScript)
            // For now, we show the logout message and let user click to go to login
        }
    }
}
