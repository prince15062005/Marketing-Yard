<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Index.Master" AutoEventWireup="true" CodeBehind="reports.aspx.cs" Inherits="Marketing_Yard.admin.reports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <!-- Main Content -->
    <main class="admin-main">
        <!-- Header -->
        <header class="admin-header">
            <div class="header-left">
                <button class="sidebar-toggle">
                    <i class="fas fa-bars"></i>
                </button>
                <h1>Reports & Analytics</h1>
            </div>
            <div class="header-right">
                <div class="admin-user">
                    <span>Welcome, Admin</span>
                    <a href="profile.html" class="user-avatar">
                        <i class="fas fa-user-circle"></i>
                    </a>
                    <div class="user-dropdown">
                        <a href="profile.html">Profile</a>
                        <a href="settings.html">Settings</a>
                        <a href="../admin-login.html">Logout</a>
                    </div>
                </div>
            </div>
        </header>

        <!-- Content Area -->
        <div class="admin-content">
            <!-- Page Header -->
            <div class="page-header">
                <div class="page-title">
                    <h2>Reports & Analytics</h2>
                    <p>Generate and view comprehensive reports</p>
                </div>
                <div class="page-actions">
                    <button class="btn btn-primary" onclick="generateReport()">
                        <i class="fas fa-plus"></i>Generate Report
                    </button>
                    <button class="btn btn-success" onclick="exportData()">
                        <i class="fas fa-download"></i>Export Data
                    </button>
                </div>
            </div>

            <!-- Report Categories -->
            <div class="reports-grid">
                <!-- User Reports -->
                <div class="report-card">
                    <div class="report-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <div class="report-content">
                        <h4>User Reports</h4>
                        <p>User registration, activity, and engagement analytics</p>
                        <div class="report-actions">
                            <button class="btn btn-sm btn-primary" onclick="viewUserReports()">
                                View Reports
                            </button>
                            <button class="btn btn-sm btn-secondary" onclick="generateUserReport()">
                                Generate
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Market Reports -->
                <div class="report-card">
                    <div class="report-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <div class="report-content">
                        <h4>Market Reports</h4>
                        <p>Price trends, market analysis, and trading statistics</p>
                        <div class="report-actions">
                            <button class="btn btn-sm btn-primary" onclick="viewMarketReports()">
                                View Reports
                            </button>
                            <button class="btn btn-sm btn-secondary" onclick="generateMarketReport()">
                                Generate
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Crop Reports -->
                <div class="report-card">
                    <div class="report-icon">
                        <i class="fas fa-seedling"></i>
                    </div>
                    <div class="report-content">
                        <h4>Crop Reports</h4>
                        <p>Crop availability, demand, and supply analysis</p>
                        <div class="report-actions">
                            <button class="btn btn-sm btn-primary" onclick="viewCropReports()">
                                View Reports
                            </button>
                            <button class="btn btn-sm btn-secondary" onclick="generateCropReport()">
                                Generate
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Financial Reports -->
                <div class="report-card">
                    <div class="report-icon">
                        <i class="fas fa-dollar-sign"></i>
                    </div>
                    <div class="report-content">
                        <h4>Financial Reports</h4>
                        <p>Revenue, transactions, and financial analytics</p>
                        <div class="report-actions">
                            <button class="btn btn-sm btn-primary" onclick="viewFinancialReports()">
                                View Reports
                            </button>
                            <button class="btn btn-sm btn-secondary" onclick="generateFinancialReport()">
                                Generate
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Recent Reports -->
            <div class="dashboard-card">
                <div class="card-header">
                    <h3>Recent Reports</h3>
                    <a href="#" class="view-all">View All</a>
                </div>
                <div class="card-content">
                    <div class="admin-table">
                        <table>
                            <thead>
                                <tr>
                                    <th>Report Name</th>
                                    <th>Type</th>
                                    <th>Generated By</th>
                                    <th>Date</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>Monthly User Activity Report</td>
                                    <td><span class="status-badge active">User</span></td>
                                    <td>Admin</td>
                                    <td>2024-01-15</td>
                                    <td>
                                        <div class="action-buttons">
                                            <button class="btn btn-sm btn-primary" onclick="viewReport(1)">
                                                <i class="fas fa-eye"></i>View
                                            </button>
                                            <button class="btn btn-sm btn-secondary" onclick="downloadReport(1)">
                                                <i class="fas fa-download"></i>Download
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td>Weekly Market Price Analysis</td>
                                    <td><span class="status-badge pending">Market</span></td>
                                    <td>Admin</td>
                                    <td>2024-01-14</td>
                                    <td>
                                        <div class="action-buttons">
                                            <button class="btn btn-sm btn-primary" onclick="viewReport(2)">
                                                <i class="fas fa-eye"></i>View
                                            </button>
                                            <button class="btn btn-sm btn-secondary" onclick="downloadReport(2)">
                                                <i class="fas fa-download"></i>Download
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td>Quarterly Crop Supply Report</td>
                                    <td><span class="status-badge active">Crop</span></td>
                                    <td>Admin</td>
                                    <td>2024-01-13</td>
                                    <td>
                                        <div class="action-buttons">
                                            <button class="btn btn-sm btn-primary" onclick="viewReport(3)">
                                                <i class="fas fa-eye"></i>View
                                            </button>
                                            <button class="btn btn-sm btn-secondary" onclick="downloadReport(3)">
                                                <i class="fas fa-download"></i>Download
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </main>
    </div>

    <!-- Generate Report Modal -->
    <div id="generateReportModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Generate New Report</h3>
                <span class="close" onclick="closeModal('generateReportModal')">&times;</span>
            </div>
            <div class="modal-body">
                <form id="reportForm">
                    <div class="form-group">
                        <label for="reportType">Report Type</label>
                        <select id="reportType" required>
                            <option value="">Select Report Type</option>
                            <option value="user">User Activity Report</option>
                            <option value="market">Market Analysis Report</option>
                            <option value="crop">Crop Supply Report</option>
                            <option value="financial">Financial Report</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="reportPeriod">Time Period</label>
                        <select id="reportPeriod" required>
                            <option value="">Select Period</option>
                            <option value="daily">Daily</option>
                            <option value="weekly">Weekly</option>
                            <option value="monthly">Monthly</option>
                            <option value="quarterly">Quarterly</option>
                            <option value="yearly">Yearly</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="reportStartDate">Start Date</label>
                        <input type="date" id="reportStartDate" required>
                    </div>
                    <div class="form-group">
                        <label for="reportEndDate">End Date</label>
                        <input type="date" id="reportEndDate" required>
                    </div>
                    <div class="form-group">
                        <label for="reportFormat">Format</label>
                        <select id="reportFormat" required>
                            <option value="pdf">PDF</option>
                            <option value="excel">Excel</option>
                            <option value="csv">CSV</option>
                        </select>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('generateReportModal')">Cancel</button>
                <button class="btn btn-primary" onclick="createReport()">Generate Report</button>
            </div>
        </div>
    </div>

</asp:Content>

