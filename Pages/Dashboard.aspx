<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Masters/Main.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="WhiteServices.ERP.Web.Pages.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Chart.js for Dashboard Graphs -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="mb-0">Overview Dashboard</h2>
        <div class="text-muted">Fiscal Year: <strong>2025-2026</strong></div>
    </div>

    <!-- KPI Cards Row -->
    <div class="row g-4 mb-4">
        <div class="col-md-4 col-sm-6">
            <div class="kpi-card" style="--primary-color: #0f4c81;">
                <i class="fas fa-shopping-cart kpi-icon"></i>
                <div class="kpi-details">
                    <p>Total Purchase</p>
                    <h3><asp:Label ID="lblTotalPurchase" runat="server" Text="৳ 0.00"></asp:Label></h3>
                </div>
            </div>
        </div>
        <div class="col-md-4 col-sm-6">
            <div class="kpi-card" style="--primary-color: #28a745;">
                <i class="fas fa-chart-line kpi-icon"></i>
                <div class="kpi-details">
                    <p>Total Sales</p>
                    <h3><asp:Label ID="lblTotalSales" runat="server" Text="৳ 0.00"></asp:Label></h3>
                </div>
            </div>
        </div>
        <div class="col-md-4 col-sm-6">
            <div class="kpi-card" style="--primary-color: #17a2b8;">
                <i class="fas fa-hand-holding-usd kpi-icon"></i>
                <div class="kpi-details">
                    <p>Total Collection</p>
                    <h3><asp:Label ID="lblTotalCollection" runat="server" Text="৳ 0.00"></asp:Label></h3>
                </div>
            </div>
        </div>
        <div class="col-md-4 col-sm-6">
            <div class="kpi-card" style="--primary-color: #dc3545;">
                <i class="fas fa-file-invoice-dollar kpi-icon"></i>
                <div class="kpi-details">
                    <p>Total Due</p>
                    <h3><asp:Label ID="lblTotalDue" runat="server" Text="৳ 0.00"></asp:Label></h3>
                </div>
            </div>
        </div>
        <div class="col-md-4 col-sm-6">
            <div class="kpi-card" style="--primary-color: #fca311;">
                <i class="fas fa-money-bill-wave kpi-icon"></i>
                <div class="kpi-details">
                    <p>Total Expense</p>
                    <h3><asp:Label ID="lblTotalExpense" runat="server" Text="৳ 0.00"></asp:Label></h3>
                </div>
            </div>
        </div>
        <div class="col-md-4 col-sm-6">
            <div class="kpi-card" style="--primary-color: #6c757d;">
                <i class="fas fa-boxes kpi-icon"></i>
                <div class="kpi-details">
                    <p>Current Inventory Value</p>
                    <h3><asp:Label ID="lblInventoryValue" runat="server" Text="৳ 0.00"></asp:Label></h3>
                </div>
            </div>
        </div>
    </div>

    <!-- Charts Row -->
    <div class="row g-4">
        <div class="col-lg-8">
            <div class="card h-100">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <span>Sales vs Purchase (Last 6 Months)</span>
                    <button class="btn btn-sm btn-outline-secondary"><i class="fas fa-download"></i> Export</button>
                </div>
                <div class="card-body">
                    <canvas id="salesChart" height="100"></canvas>
                </div>
            </div>
        </div>
        <div class="col-lg-4">
            <div class="card h-100">
                <div class="card-header">Expense Breakdown</div>
                <div class="card-body">
                    <canvas id="expenseChart" height="200"></canvas>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            // Mock Chart Data Initialization
            const ctxSales = document.getElementById('salesChart').getContext('2d');
            new Chart(ctxSales, {
                type: 'bar',
                data: {
                    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
                    datasets: [
                        {
                            label: 'Sales',
                            backgroundColor: '#28a745',
                            data: [12000, 19000, 30000, 50000, 20000, 30000]
                        },
                        {
                            label: 'Purchase',
                            backgroundColor: '#0f4c81',
                            data: [10000, 15000, 25000, 40000, 18000, 28000]
                        }
                    ]
                },
                options: { responsive: true, maintainAspectRatio: false }
            });

            const ctxExpense = document.getElementById('expenseChart').getContext('2d');
            new Chart(ctxExpense, {
                type: 'doughnut',
                data: {
                    labels: ['Office Rent', 'Salary', 'Utilities', 'Marketing'],
                    datasets: [{
                        backgroundColor: ['#0f4c81', '#fca311', '#17a2b8', '#dc3545'],
                        data: [40, 35, 15, 10]
                    }]
                },
                options: { responsive: true, maintainAspectRatio: false }
            });
        });
    </script>
</asp:Content>
