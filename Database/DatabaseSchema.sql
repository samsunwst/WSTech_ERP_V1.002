-- =========================================================
-- WST ERP Database Schema
-- SQL Server Database Script
-- =========================================================

-- Create Database
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'WSTERP_DB')
BEGIN
    CREATE DATABASE WSTERP_DB;
END
GO

USE WSTERP_DB;
GO

-- =========================================================
-- Users Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Users]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Users] (
        [UserID] INT IDENTITY(1,1) PRIMARY KEY,
        [Username] NVARCHAR(50) NOT NULL UNIQUE,
        [PasswordHash] NVARCHAR(256) NOT NULL,
        [Salt] NVARCHAR(128) NOT NULL,
        [Email] NVARCHAR(100) NOT NULL,
        [FullName] NVARCHAR(100),
        [Phone] NVARCHAR(20),
        [DepartmentID] INT,
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [LastLoginDate] DATETIME,
        [DeletedDate] DATETIME,
        [DeletedBy] INT
    );
END
GO

-- =========================================================
-- Roles Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Roles]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Roles] (
        [RoleID] INT IDENTITY(1,1) PRIMARY KEY,
        [RoleName] NVARCHAR(50) NOT NULL UNIQUE,
        [Description] NVARCHAR(255),
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME
    );
END
GO

-- =========================================================
-- UserRoles Table (Many-to-Many relationship)
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[UserRoles]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[UserRoles] (
        [UserRoleID] INT IDENTITY(1,1) PRIMARY KEY,
        [UserID] INT NOT NULL FOREIGN KEY REFERENCES [Users]([UserID]),
        [RoleID] INT NOT NULL FOREIGN KEY REFERENCES [Roles]([RoleID]),
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        UNIQUE([UserID], [RoleID])
    );
END
GO

-- =========================================================
-- Departments Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Departments]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Departments] (
        [DepartmentID] INT IDENTITY(1,1) PRIMARY KEY,
        [DepartmentName] NVARCHAR(100) NOT NULL,
        [DepartmentCode] NVARCHAR(20) UNIQUE,
        [Description] NVARCHAR(255),
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME
    );
END
GO

-- =========================================================
-- Units Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Units]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Units] (
        [UnitID] INT IDENTITY(1,1) PRIMARY KEY,
        [UnitName] NVARCHAR(50) NOT NULL,
        [UnitCode] NVARCHAR(20) UNIQUE,
        [Description] NVARCHAR(255),
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME
    );
END
GO

-- =========================================================
-- Products Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Products]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Products] (
        [ProductID] INT IDENTITY(1,1) PRIMARY KEY,
        [ProductName] NVARCHAR(200) NOT NULL,
        [ProductCode] NVARCHAR(50) UNIQUE,
        [Category] NVARCHAR(100),
        [UnitID] INT FOREIGN KEY REFERENCES [Units]([UnitID]),
        [SalePrice] DECIMAL(18,2) DEFAULT 0,
        [PurchasePrice] DECIMAL(18,2) DEFAULT 0,
        [CurrentStock] DECIMAL(18,2) DEFAULT 0,
        [ReorderLevel] DECIMAL(18,2) DEFAULT 0,
        [Description] NVARCHAR(MAX),
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME
    );
END
GO

-- =========================================================
-- Vendors Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Vendors]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Vendors] (
        [VendorID] INT IDENTITY(1,1) PRIMARY KEY,
        [VendorName] NVARCHAR(200) NOT NULL,
        [VendorCode] NVARCHAR(50) UNIQUE,
        [ContactPerson] NVARCHAR(100),
        [Email] NVARCHAR(100),
        [Phone] NVARCHAR(20),
        [Address] NVARCHAR(500),
        [City] NVARCHAR(50),
        [Country] NVARCHAR(50) DEFAULT 'Bangladesh',
        [TaxID] NVARCHAR(50),
        [CreditLimit] DECIMAL(18,2) DEFAULT 0,
        [CurrentDue] DECIMAL(18,2) DEFAULT 0,
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME
    );
END
GO

-- =========================================================
-- Customers Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Customers]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Customers] (
        [CustomerID] INT IDENTITY(1,1) PRIMARY KEY,
        [CustomerName] NVARCHAR(200) NOT NULL,
        [CustomerCode] NVARCHAR(50) UNIQUE,
        [ContactPerson] NVARCHAR(100),
        [Email] NVARCHAR(100),
        [Phone] NVARCHAR(20),
        [Address] NVARCHAR(500),
        [City] NVARCHAR(50),
        [Country] NVARCHAR(50) DEFAULT 'Bangladesh',
        [TaxID] NVARCHAR(50),
        [CreditLimit] DECIMAL(18,2) DEFAULT 0,
        [CurrentDue] DECIMAL(18,2) DEFAULT 0,
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME
    );
END
GO

-- =========================================================
-- PaymentTypes Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[PaymentTypes]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[PaymentTypes] (
        [PaymentTypeID] INT IDENTITY(1,1) PRIMARY KEY,
        [PaymentTypeName] NVARCHAR(50) NOT NULL,
        [Description] NVARCHAR(255),
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME
    );
END
GO

-- =========================================================
-- ExpenseTypes Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ExpenseTypes]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[ExpenseTypes] (
        [ExpenseTypeID] INT IDENTITY(1,1) PRIMARY KEY,
        [ExpenseTypeName] NVARCHAR(100) NOT NULL,
        [Description] NVARCHAR(255),
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME
    );
END
GO

-- =========================================================
-- UserTypes Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[UserTypes]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[UserTypes] (
        [UserTypeID] INT IDENTITY(1,1) PRIMARY KEY,
        [UserTypeName] NVARCHAR(50) NOT NULL,
        [Description] NVARCHAR(255),
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME
    );
END
GO

-- =========================================================
-- Purchases Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Purchases]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Purchases] (
        [PurchaseID] INT IDENTITY(1,1) PRIMARY KEY,
        [PurchaseInvoiceNo] NVARCHAR(50) NOT NULL,
        [VendorID] INT NOT NULL FOREIGN KEY REFERENCES [Vendors]([VendorID]),
        [PurchaseDate] DATETIME DEFAULT GETDATE(),
        [PaymentTypeID] INT FOREIGN KEY REFERENCES [PaymentTypes]([PaymentTypeID]),
        [Reference] NVARCHAR(100),
        [TotalAmount] DECIMAL(18,2) DEFAULT 0,
        [PaidAmount] DECIMAL(18,2) DEFAULT 0,
        [DueAmount] DECIMAL(18,2) DEFAULT 0,
        [Remarks] NVARCHAR(MAX),
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME,
        [CreatedBy] INT,
        [ModifiedBy] INT
    );
END
GO

-- =========================================================
-- PurchaseDetails Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[PurchaseDetails]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[PurchaseDetails] (
        [PurchaseDetailID] INT IDENTITY(1,1) PRIMARY KEY,
        [PurchaseID] INT NOT NULL FOREIGN KEY REFERENCES [Purchases]([PurchaseID]),
        [ProductID] INT NOT NULL FOREIGN KEY REFERENCES [Products]([ProductID]),
        [Quantity] DECIMAL(18,2) NOT NULL,
        [UnitPrice] DECIMAL(18,2) NOT NULL,
        [TotalPrice] DECIMAL(18,2) NOT NULL,
        [Remarks] NVARCHAR(MAX)
    );
END
GO

-- =========================================================
-- Sales Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Sales]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Sales] (
        [SaleID] INT IDENTITY(1,1) PRIMARY KEY,
        [SaleInvoiceNo] NVARCHAR(50) NOT NULL,
        [CustomerID] INT NOT NULL FOREIGN KEY REFERENCES [Customers]([CustomerID]),
        [SaleDate] DATETIME DEFAULT GETDATE(),
        [PaymentTypeID] INT FOREIGN KEY REFERENCES [PaymentTypes]([PaymentTypeID]),
        [Reference] NVARCHAR(100),
        [TotalAmount] DECIMAL(18,2) DEFAULT 0,
        [PaidAmount] DECIMAL(18,2) DEFAULT 0,
        [DueAmount] DECIMAL(18,2) DEFAULT 0,
        [Remarks] NVARCHAR(MAX),
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME,
        [CreatedBy] INT,
        [ModifiedBy] INT
    );
END
GO

-- =========================================================
-- SaleDetails Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[SaleDetails]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[SaleDetails] (
        [SaleDetailID] INT IDENTITY(1,1) PRIMARY KEY,
        [SaleID] INT NOT NULL FOREIGN KEY REFERENCES [Sales]([SaleID]),
        [ProductID] INT NOT NULL FOREIGN KEY REFERENCES [Products]([ProductID]),
        [Quantity] DECIMAL(18,2) NOT NULL,
        [UnitPrice] DECIMAL(18,2) NOT NULL,
        [TotalPrice] DECIMAL(18,2) NOT NULL,
        [Remarks] NVARCHAR(MAX)
    );
END
GO

-- =========================================================
-- Expenses Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Expenses]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Expenses] (
        [ExpenseID] INT IDENTITY(1,1) PRIMARY KEY,
        [ExpenseTypeID] INT NOT NULL FOREIGN KEY REFERENCES [ExpenseTypes]([ExpenseTypeID]),
        [ExpenseDate] DATETIME DEFAULT GETDATE(),
        [Amount] DECIMAL(18,2) NOT NULL,
        [PaymentTypeID] INT FOREIGN KEY REFERENCES [PaymentTypes]([PaymentTypeID]),
        [Reference] NVARCHAR(100),
        [Remarks] NVARCHAR(MAX),
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME,
        [CreatedBy] INT,
        [ModifiedBy] INT
    );
END
GO

-- =========================================================
-- Challans Table
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Challans]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Challans] (
        [ChallanID] INT IDENTITY(1,1) PRIMARY KEY,
        [ChallanNo] NVARCHAR(50) NOT NULL,
        [ChallanType] NVARCHAR(20) NOT NULL, -- 'Inward' or 'Outward'
        [ReferenceID] INT, -- PurchaseID or SaleID
        [ReferenceType] NVARCHAR(20), -- 'Purchase' or 'Sale'
        [ChallanDate] DATETIME DEFAULT GETDATE(),
        [Remarks] NVARCHAR(MAX),
        [IsActive] BIT DEFAULT 1,
        [IsDeleted] BIT DEFAULT 0,
        [CreatedDate] DATETIME DEFAULT GETDATE(),
        [ModifiedDate] DATETIME,
        [DeletedDate] DATETIME,
        [CreatedBy] INT
    );
END
GO

-- =========================================================
-- Ledger Table (for tracking all transactions)
-- =========================================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Ledger]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Ledger] (
        [LedgerID] INT IDENTITY(1,1) PRIMARY KEY,
        [TransactionType] NVARCHAR(50) NOT NULL, -- 'Purchase', 'Sale', 'Payment', 'Receive', 'Expense'
        [TransactionID] INT NOT NULL,
        [DebitAmount] DECIMAL(18,2) DEFAULT 0,
        [CreditAmount] DECIMAL(18,2) DEFAULT 0,
        [Balance] DECIMAL(18,2) DEFAULT 0,
        [TransactionDate] DATETIME DEFAULT GETDATE(),
        [Remarks] NVARCHAR(MAX),
        [CreatedBy] INT,
        [CreatedDate] DATETIME DEFAULT GETDATE()
    );
END
GO

-- =========================================================
-- Insert Default Data
-- =========================================================

-- Default Roles
IF NOT EXISTS (SELECT 1 FROM [Roles] WHERE RoleName = 'Admin')
BEGIN
    INSERT INTO [Roles] (RoleName, Description, IsActive) VALUES ('Admin', 'System Administrator with full access', 1);
END

IF NOT EXISTS (SELECT 1 FROM [Roles] WHERE RoleName = 'Manager')
BEGIN
    INSERT INTO [Roles] (RoleName, Description, IsActive) VALUES ('Manager', 'Manager with operational access', 1);
END

IF NOT EXISTS (SELECT 1 FROM [Roles] WHERE RoleName = 'User')
BEGIN
    INSERT INTO [Roles] (RoleName, Description, IsActive) VALUES ('User', 'Regular user with limited access', 1);
END

-- Default Admin User (password: admin123)
-- Password hash is generated using SHA256 with salt
IF NOT EXISTS (SELECT 1 FROM [Users] WHERE Username = 'admin')
BEGIN
    DECLARE @salt NVARCHAR(128) = 'WST_ERP_ADMIN_SALT_2025';
    DECLARE @passwordHash NVARCHAR(256);
    SET @passwordHash = CONVERT(NVARCHAR(256), HashBytes('SHA2_256', CONVERT(VARBINARY, 'admin123' + @salt)), 2);
    
    INSERT INTO [Users] (Username, PasswordHash, Salt, Email, FullName, IsActive) 
    VALUES ('admin', @passwordHash, @salt, 'admin@whiteservices.com', 'System Administrator', 1);
    
    -- Assign Admin role to admin user
    DECLARE @adminUserID INT = SCOPE_IDENTITY();
    DECLARE @adminRoleID INT = (SELECT RoleID FROM Roles WHERE RoleName = 'Admin');
    
    INSERT INTO [UserRoles] (UserID, RoleID) VALUES (@adminUserID, @adminRoleID);
END

-- Default Payment Types
IF NOT EXISTS (SELECT 1 FROM [PaymentTypes] WHERE PaymentTypeName = 'Cash')
BEGIN
    INSERT INTO [PaymentTypes] (PaymentTypeName, Description) VALUES ('Cash', 'Cash Payment');
END

IF NOT EXISTS (SELECT 1 FROM [PaymentTypes] WHERE PaymentTypeName = 'Bank Transfer')
BEGIN
    INSERT INTO [PaymentTypes] (PaymentTypeName, Description) VALUES ('Bank Transfer', 'Bank Transfer Payment');
END

IF NOT EXISTS (SELECT 1 FROM [PaymentTypes] WHERE PaymentTypeName = 'Check')
BEGIN
    INSERT INTO [PaymentTypes] (PaymentTypeName, Description) VALUES ('Check', 'Check Payment');
END

IF NOT EXISTS (SELECT 1 FROM [PaymentTypes] WHERE PaymentTypeName = 'Mobile Banking')
BEGIN
    INSERT INTO [PaymentTypes] (PaymentTypeName, Description) VALUES ('Mobile Banking', 'Mobile Banking Payment (bKash, Nagad, etc.)');
END

-- Default Units
IF NOT EXISTS (SELECT 1 FROM [Units] WHERE UnitCode = 'PCS')
BEGIN
    INSERT INTO [Units] (UnitName, UnitCode, Description) VALUES ('Pieces', 'PCS', 'Individual pieces/items');
END

IF NOT EXISTS (SELECT 1 FROM [Units] WHERE UnitCode = 'KG')
BEGIN
    INSERT INTO [Units] (UnitName, UnitCode, Description) VALUES ('Kilogram', 'KG', 'Weight in kilograms');
END

IF NOT EXISTS (SELECT 1 FROM [Units] WHERE UnitCode = 'LTR')
BEGIN
    INSERT INTO [Units] (UnitName, UnitCode, Description) VALUES ('Liter', 'LTR', 'Volume in liters');
END

IF NOT EXISTS (SELECT 1 FROM [Units] WHERE UnitCode = 'BOX')
BEGIN
    INSERT INTO [Units] (UnitName, UnitCode, Description) VALUES ('Box', 'BOX', 'Box containing multiple items');
END

-- Default Expense Types
IF NOT EXISTS (SELECT 1 FROM [ExpenseTypes] WHERE ExpenseTypeName = 'Office Rent')
BEGIN
    INSERT INTO [ExpenseTypes] (ExpenseTypeName, Description) VALUES ('Office Rent', 'Monthly office rent expense');
END

IF NOT EXISTS (SELECT 1 FROM [ExpenseTypes] WHERE ExpenseTypeName = 'Salary')
BEGIN
    INSERT INTO [ExpenseTypes] (ExpenseTypeName, Description) VALUES ('Salary', 'Employee salary expenses');
END

IF NOT EXISTS (SELECT 1 FROM [ExpenseTypes] WHERE ExpenseTypeName = 'Utilities')
BEGIN
    INSERT INTO [ExpenseTypes] (ExpenseTypeName, Description) VALUES ('Utilities', 'Electricity, water, gas, internet bills');
END

IF NOT EXISTS (SELECT 1 FROM [ExpenseTypes] WHERE ExpenseTypeName = 'Marketing')
BEGIN
    INSERT INTO [ExpenseTypes] (ExpenseTypeName, Description) VALUES ('Marketing', 'Marketing and advertising expenses');
END

PRINT 'Database schema created successfully!';
PRINT 'Default admin user created: username=admin, password=admin123';
GO
