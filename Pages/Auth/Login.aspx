<%@ Page Title="Login" Language="C#" MasterPageFile="~/Masters/Main.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WhiteServices.ERP.Web.Pages.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .login-container {
            max-width: 450px;
            margin: 50px auto;
            padding: 30px;
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .login-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .login-logo {
            width: 80px;
            height: 80px;
            margin-bottom: 15px;
        }
        .login-title {
            font-size: 1.8rem;
            font-weight: 600;
            color: #0f4c81;
            margin-bottom: 5px;
        }
        .login-subtitle {
            color: #888;
            font-size: 0.9rem;
        }
        .form-floating > label {
            color: #666;
        }
        .btn-login {
            background: linear-gradient(135deg, #0f4c81 0%, #1e62a0 100%);
            border: none;
            padding: 12px;
            font-weight: 500;
            letter-spacing: 0.5px;
        }
        .btn-login:hover {
            background: linear-gradient(135deg, #0c3e69 0%, #165087 100%);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(15, 76, 129, 0.3);
        }
        .forgot-password {
            text-align: right;
            margin-top: 10px;
        }
        .forgot-password a {
            color: #0f4c81;
            text-decoration: none;
            font-size: 0.9rem;
        }
        .forgot-password a:hover {
            text-decoration: underline;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="login-container">
        <div class="login-header">
            <img src="~/Assets/images/logo.png" alt="WST ERP Logo" class="login-logo" runat="server" onerror="this.style.display='none'" />
            <h1 class="login-title">WST ERP</h1>
            <p class="login-subtitle">Sign in to your account</p>
        </div>

        <asp:Panel ID="pnlMessage" runat="server"></asp:Panel>

        <asp:ValidationSummary ID="valSummary" runat="server" CssClass="alert alert-danger" DisplayMode="BulletList" ShowMessageBox="false" ShowSummary="true" />

        <div class="form-floating mb-3">
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Username" AutoCompleteType="UserName"></asp:TextBox>
            <label for="<%= txtUsername.ClientID %>">Username</label>
            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="Username is required" CssClass="text-danger small" Display="Dynamic" SetFocusOnError="true"></asp:RequiredFieldValidator>
        </div>

        <div class="form-floating mb-3">
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Password" AutoCompleteType="Password"></asp:TextBox>
            <label for="<%= txtPassword.ClientID %>">Password</label>
            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" CssClass="text-danger small" Display="Dynamic" SetFocusOnError="true"></asp:RequiredFieldValidator>
        </div>

        <div class="mb-3">
            <div class="form-check">
                <asp:CheckBox ID="chkRememberMe" runat="server" CssClass="form-check-input" />
                <label class="form-check-label" for="<%= chkRememberMe.ClientID %>">
                    Remember me
                </label>
            </div>
        </div>

        <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn btn-primary btn-login w-100 mb-3" OnClick="btnLogin_Click" />

        <div class="forgot-password">
            <a href="#" runat="server" onclick="alert('Please contact administrator to reset your password.'); return false;">Forgot Password?</a>
        </div>

        <hr class="my-4" />

        <div class="text-center small text-muted">
            <p>&copy; <%: DateTime.Now.Year %> White Services Technology Limited</p>
        </div>
    </div>
</asp:Content>
