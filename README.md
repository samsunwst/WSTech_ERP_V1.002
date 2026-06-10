# WST ERP System

A comprehensive Enterprise Resource Planning (ERP) system built with ASP.NET Web Forms, Bootstrap 5, and SQL Server.

## Features

### Authentication & Authorization
- Forms-based authentication with custom membership provider
- Role-based access control (Admin, Manager, User)
- Remember me functionality
- Secure password hashing with SHA-256 and salt

### Modules

#### Masters
- **Products**: Manage product catalog with pricing and inventory
- **Vendors**: Supplier/vendor management
- **Customers**: Customer database management

#### Transactions
- **Purchase**: Purchase order entry and management
- **Sales**: Sales invoice creation and tracking
- **Expense**: Expense recording and categorization
- **Payment Receive**: Customer payment collection
- **Challan**: Delivery challan generation

#### Configurations
- **Units**: Measurement units setup
- **Departments**: Organizational department structure
- **Payment Types**: Payment method configuration
- **Expense Types**: Expense category setup
- **User Types**: User classification

#### Admin
- **Users**: User account management
- **Role Management**: Role assignment and permissions

#### Inventory
- **Ledger**: Transaction history and account ledger

### Dashboard
- KPI cards showing key metrics
- Sales vs Purchase charts (last 6 months)
- Expense breakdown visualization
- Real-time data updates

## Technology Stack

- **Frontend**: HTML5, CSS3, Bootstrap 5, JavaScript, jQuery
- **Backend**: ASP.NET Web Forms, C#
- **Database**: Microsoft SQL Server
- **Charts**: Chart.js
- **Icons**: Font Awesome

## Project Structure

```
/WST-ERP
├── App_Code/
│   ├── BasePage.cs           # Base page class with common functionality
│   ├── DBHelper.cs           # Database helper utilities
│   ├── CustomMembershipProvider.cs  # Custom authentication
│   └── CustomRoleProvider.cs        # Custom role management
├── Assets/
│   ├── css/
│   │   └── theme.css         # Custom theme styles
│   ├── js/
│   │   └── site.js           # Common JavaScript functions
│   └── images/
├── Database/
│   └── DatabaseSchema.sql    # Database creation script
├── Masters/
│   ├── Main.Master           # Master page layout
│   └── Main.Master.cs        # Master page code-behind
├── Pages/
│   ├── Admin/
│   ├── Auth/
│   │   ├── Login.aspx        # Login page
│   │   └── Logout.aspx       # Logout page
│   ├── Configurations/
│   ├── Inventory/
│   ├── Masters/
│   ├── Transactions/
│   └── Dashboard.aspx        # Main dashboard
└── Web.config                # Application configuration
```

## Installation

### Prerequisites
- Windows Server or IIS
- .NET Framework 4.7.2 or higher
- Microsoft SQL Server 2016 or higher
- Visual Studio 2019/2022 (optional, for development)

### Database Setup

1. Open SQL Server Management Studio
2. Connect to your SQL Server instance
3. Execute the `Database/DatabaseSchema.sql` script
4. This will create:
   - The WSTERP_DB database
   - All required tables
   - Default roles (Admin, Manager, User)
   - Default admin user (username: `admin`, password: `admin123`)

### Application Configuration

1. Update the connection string in `Web.config`:
```xml
<connectionStrings>
  <add name="ERPConnectionString" 
       connectionString="Data Source=YOUR_SERVER;Initial Catalog=WSTERP_DB;Integrated Security=True;MultipleActiveResultSets=True" 
       providerName="System.Data.SqlClient"/>
</connectionStrings>
```

2. Deploy the application to IIS or run in Visual Studio

### Default Credentials

- **Username**: `admin`
- **Password**: `admin123`

**Important**: Change the default password immediately after first login!

## Configuration

### Web.config Settings

Key configuration options in `Web.config`:

- **Connection Strings**: Database connection configuration
- **Authentication**: Forms authentication settings
- **Session State**: Session timeout configuration
- **App Settings**: Company information and system preferences

### Theme Customization

Edit `Assets/css/theme.css` to customize:
- Color scheme
- Typography
- Component styles
- Responsive breakpoints

## Security Features

- Password hashing with SHA-256 and unique salt
- Forms authentication with encrypted cookies
- Role-based authorization
- SQL injection prevention through parameterized queries
- Cross-site scripting (XSS) protection
- Session management with timeout

## API Reference

### DBHelper Class

Common database operations:
- `ExecuteQuery()` - Execute SELECT queries
- `ExecuteNonQuery()` - Execute INSERT/UPDATE/DELETE
- `ExecuteScalar()` - Get single value
- `ExecuteStoredProcedure()` - Call stored procedures
- `Insert()`, `Update()`, `Delete()` - CRUD operations

### BasePage Class

Common page functionality:
- `IsAuthenticated()` - Check login status
- `GetCurrentUserID()` - Get logged-in user ID
- `GetUserRole()` - Get user role
- `HasPermission()` - Check user permissions
- `ShowMessage()` - Display notifications

## Development

### Building from Source

1. Clone the repository
2. Open in Visual Studio
3. Restore NuGet packages
4. Update connection string
5. Build and run

### Adding New Pages

1. Create new `.aspx` file in appropriate folder
2. Set `MasterPageFile` to `~/Masters/Main.Master`
3. Add code-behind class inheriting from `BasePage`
4. Implement business logic using `DBHelper`

## Troubleshooting

### Common Issues

**Login fails:**
- Verify database connection string
- Check if Users table has data
- Ensure password hash matches

**Permission denied:**
- Verify user role assignment in UserRoles table
- Check RoleMenuAccess configuration

**Database errors:**
- Run DatabaseSchema.sql script
- Verify SQL Server is running
- Check connection string credentials

## License

Copyright © White Services Technology Limited. All Rights Reserved.

## Support

For technical support, contact: info@whiteservices.com
