using System;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WhiteServices.ERP.Web.Masters
{
    public partial class Main : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is authenticated
                if (Context.User.Identity.IsAuthenticated)
                {
                    lblUsername.Text = Context.User.Identity.Name;
                    LoadUserMenu();
                }
                else
                {
                    // Redirect to login if not authenticated and not on login page
                    string currentPage = Request.Path.ToLower();
                    if (!currentPage.Contains("login.aspx") && !currentPage.Contains("logout.aspx"))
                    {
                        Response.Redirect("~/Pages/Auth/Login.aspx");
                    }
                }
            }
        }

        private void LoadUserMenu()
        {
            // Get user role from session or cookie
            string userRole = Session["UserRole"] as string ?? "Admin";
            
            // Clear existing menu items except Dashboard
            DynamicMenu.Items.Clear();
            
            // Add Dashboard
            MenuItem dashboardItem = new MenuItem("Dashboard", "Dashboard", "~/Pages/Dashboard.aspx");
            DynamicMenu.Items.Add(dashboardItem);
            
            // Add menu based on role
            switch (userRole)
            {
                case "Admin":
                    AddMasterMenu();
                    AddTransactionMenu();
                    AddConfigurationMenu();
                    AddAdminMenu();
                    break;
                case "Manager":
                    AddMasterMenu();
                    AddTransactionMenu();
                    AddConfigurationMenu();
                    break;
                case "User":
                    AddTransactionMenu();
                    break;
                default:
                    AddMasterMenu();
                    break;
            }
        }

        private void AddMasterMenu()
        {
            MenuItem mastersItem = new MenuItem("Masters", "Masters");
            mastersItem.ChildItems.Add(new MenuItem("Products", "Products", "~/Pages/Masters/Products.aspx"));
            mastersItem.ChildItems.Add(new MenuItem("Vendors", "Vendors", "~/Pages/Masters/Vendors.aspx"));
            mastersItem.ChildItems.Add(new MenuItem("Customers", "Customers", "~/Pages/Masters/Customers.aspx"));
            DynamicMenu.Items.Add(mastersItem);
        }

        private void AddTransactionMenu()
        {
            MenuItem transactionItem = new MenuItem("Transactions", "Transactions");
            transactionItem.ChildItems.Add(new MenuItem("Purchase", "Purchase", "~/Pages/Transactions/Purchase.aspx"));
            transactionItem.ChildItems.Add(new MenuItem("Sales", "Sales", "~/Pages/Transactions/Sales.aspx"));
            transactionItem.ChildItems.Add(new MenuItem("Expense", "Expense", "~/Pages/Transactions/Expense.aspx"));
            transactionItem.ChildItems.Add(new MenuItem("Payment Receive", "PaymentReceive", "~/Pages/Transactions/PaymentReceive.aspx"));
            transactionItem.ChildItems.Add(new MenuItem("Challan", "Challan", "~/Pages/Transactions/Challan.aspx"));
            DynamicMenu.Items.Add(transactionItem);
        }

        private void AddConfigurationMenu()
        {
            MenuItem configItem = new MenuItem("Configuration", "Configuration");
            configItem.ChildItems.Add(new MenuItem("Units", "Units", "~/Pages/Configurations/Units.aspx"));
            configItem.ChildItems.Add(new MenuItem("Departments", "Departments", "~/Pages/Configurations/Departments.aspx"));
            configItem.ChildItems.Add(new MenuItem("Payment Types", "PaymentTypes", "~/Pages/Configurations/PaymentTypes.aspx"));
            configItem.ChildItems.Add(new MenuItem("Expense Types", "ExpenseTypes", "~/Pages/Configurations/ExpenseTypes.aspx"));
            configItem.ChildItems.Add(new MenuItem("User Types", "UserTypes", "~/Pages/Configurations/UserTypes.aspx"));
            DynamicMenu.Items.Add(configItem);
        }

        private void AddAdminMenu()
        {
            MenuItem adminItem = new MenuItem("Admin", "Admin");
            adminItem.ChildItems.Add(new MenuItem("Users", "Users", "~/Pages/Admin/Users.aspx"));
            adminItem.ChildItems.Add(new MenuItem("Role Management", "RoleManagement", "~/Pages/Admin/RoleManagement.aspx"));
            DynamicMenu.Items.Add(adminItem);
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Clear authentication cookie
            FormsAuthentication.SignOut();
            
            // Clear session
            Session.Clear();
            Session.Abandon();
            
            // Redirect to login page
            Response.Redirect("~/Pages/Auth/Login.aspx");
        }
    }
}
