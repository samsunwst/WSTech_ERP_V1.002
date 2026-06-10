<%@ Page Title="Logout" Language="C#" MasterPageFile="~/Masters/Main.Master" AutoEventWireup="true" CodeBehind="Logout.aspx.cs" Inherits="WhiteServices.ERP.Web.Pages.Logout" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="text-center mt-5">
        <div class="card shadow-sm border-0" style="max-width: 500px; margin: 0 auto;">
            <div class="card-body p-5">
                <i class="fas fa-sign-out-alt text-primary" style="font-size: 4rem; margin-bottom: 20px;"></i>
                <h2 class="mb-3">You have been logged out</h2>
                <p class="text-muted mb-4">Thank you for using WST ERP. You will be redirected to the login page shortly.</p>
                <a href="~/Pages/Auth/Login.aspx" class="btn btn-primary" runat="server">
                    <i class="fas fa-arrow-left me-2"></i>Go to Login
                </a>
            </div>
        </div>
    </div>
</asp:Content>
