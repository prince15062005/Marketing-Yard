<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Index.Master" AutoEventWireup="true" CodeBehind="marketprices.aspx.cs" Inherits="Marketing_Yard.admin.marketprices" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <main class="admin-main">
        <!-- Header -->
        <header class="admin-header">
            <div class="header-left">
                <button class="sidebar-toggle">
                    <i class="fas fa-bars"></i>
                </button>
                <h1>Market Prices Management</h1>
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
                    <h2>Manage Market Prices</h2>
                    <p>Update and manage crop market prices</p>
                </div>
                <div class="page-actions">
                    <button class="btn btn-primary" onclick="showModal('newPriceModal')">
                        <i class="fas fa-plus"></i>Add New Price
                    </button>
                    <button class="btn btn-success" onclick="bulkUpdatePrices()">
                        <i class="fas fa-upload"></i>Bulk Update
                    </button>
                </div>
            </div>

            <!-- Price Overview Cards -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <div class="stat-content">
                        <h3>₹2,450</h3>
                        <p>Average Price (per kg)</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fas fa-arrow-up"></i>
                    </div>
                    <div class="stat-content">
                        <h3>+12.5%</h3>
                        <p>Price Increase (This Week)</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fas fa-seedling"></i>
                    </div>
                    <div class="stat-content">
                        <h3>24</h3>
                        <p>Active Crops</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">
                        <i class="fas fa-calendar"></i>
                    </div>
                    <div class="stat-content">
                        <h3>Today</h3>
                        <p>Last Updated</p>
                    </div>
                </div>
            </div>

            <!-- Filters -->
            <div class="search-filter">
                <div class="filter-row">
                    <div class="filter-group">
                        <label for="cropFilter">Crop</label>
                        <select id="cropFilter">
                            <option value="">All Crops</option>
                            <option value="wheat">Wheat</option>
                            <option value="rice">Rice</option>
                            <option value="cotton">Cotton</option>
                            <option value="sugarcane">Sugarcane</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label for="marketFilter">Market</label>
                        <select id="marketFilter">
                            <option value="">All Markets</option>
                            <option value="rajkot">Rajkot</option>
                            <option value="ahmedabad">Ahmedabad</option>
                            <option value="surat">Surat</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label for="dateFilter">Date</label>
                        <input type="date" id="dateFilter">
                    </div>
                    <div class="filter-group">
                        <label>&nbsp;</label>
                        <button class="btn btn-secondary" onclick="clearFilters()">
                            <i class="fas fa-times"></i>Clear Filters
                        </button>
                    </div>
                </div>
            </div>

            <!-- Prices Table -->
            <div class="admin-table">
                <table>
                    <thead>
                        <tr>
                            <th>Crop</th>
                            <th>Market</th>
                            <th>Price (₹/kg)</th>
                            <th>Change</th>
                            <th>Date</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Wheat</td>
                            <td>Rajkot</td>
                            <td>₹2,200</td>
                            <td><span class="stat-change positive">+5.2%</span></td>
                            <td>2024-01-15</td>
                            <td>
                                <div class="action-buttons">
                                    <button class="btn btn-sm btn-primary" onclick="viewPrice(1)">
                                        <i class="fas fa-eye"></i>View
                                    </button>
                                    <button class="btn btn-sm btn-secondary" onclick="editPrice(1)">
                                        <i class="fas fa-edit"></i>Edit
                                    </button>
                                    <button class="btn btn-sm btn-danger" onclick="deletePrice(1)">
                                        <i class="fas fa-trash"></i>Delete
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td>Rice</td>
                            <td>Ahmedabad</td>
                            <td>₹3,100</td>
                            <td><span class="stat-change positive">+3.8%</span></td>
                            <td>2024-01-15</td>
                            <td>
                                <div class="action-buttons">
                                    <button class="btn btn-sm btn-primary" onclick="viewPrice(2)">
                                        <i class="fas fa-eye"></i>View
                                    </button>
                                    <button class="btn btn-sm btn-secondary" onclick="editPrice(2)">
                                        <i class="fas fa-edit"></i>Edit
                                    </button>
                                    <button class="btn btn-sm btn-danger" onclick="deletePrice(2)">
                                        <i class="fas fa-trash"></i>Delete
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td>Cotton</td>
                            <td>Surat</td>
                            <td>₹6,500</td>
                            <td><span class="stat-change negative">-2.1%</span></td>
                            <td>2024-01-15</td>
                            <td>
                                <div class="action-buttons">
                                    <button class="btn btn-sm btn-primary" onclick="viewPrice(3)">
                                        <i class="fas fa-eye"></i>View
                                    </button>
                                    <button class="btn btn-sm btn-secondary" onclick="editPrice(3)">
                                        <i class="fas fa-edit"></i>Edit
                                    </button>
                                    <button class="btn btn-sm btn-danger" onclick="deletePrice(3)">
                                        <i class="fas fa-trash"></i>Delete
                                    </button>
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <!-- Pagination -->
            <div class="pagination">
                <a href="#" class="active">1</a>
                <a href="#">2</a>
                <a href="#">3</a>
                <a href="#">Next</a>
            </div>
        </div>
    </main>
    </div>

    <!-- New Price Modal -->
    <div id="newPriceModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Add New Price</h3>
                <span class="close" onclick="closeModal('newPriceModal')">&times;</span>
            </div>
            <div class="modal-body">
                <form id="priceForm">
                    <div class="form-group">
                        <label for="priceCrop">Crop</label>
                        <select id="priceCrop" required>
                            <option value="">Select Crop</option>
                            <option value="wheat">Wheat</option>
                            <option value="rice">Rice</option>
                            <option value="cotton">Cotton</option>
                            <option value="sugarcane">Sugarcane</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="priceMarket">Market</label>
                        <select id="priceMarket" required>
                            <option value="">Select Market</option>
                            <option value="rajkot">Rajkot</option>
                            <option value="ahmedabad">Ahmedabad</option>
                            <option value="surat">Surat</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="priceAmount">Price (₹/kg)</label>
                        <input type="number" id="priceAmount" step="0.01" required>
                    </div>
                    <div class="form-group">
                        <label for="priceDate">Date</label>
                        <input type="date" id="priceDate" required>
                    </div>
                    <div class="form-group">
                        <label for="priceNotes">Notes</label>
                        <textarea id="priceNotes" rows="3"></textarea>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('newPriceModal')">Cancel</button>
                <button class="btn btn-primary" onclick="savePrice()">Save Price</button>
            </div>
        </div>
    </div>

    <!-- Bulk Update Modal -->
    <div id="bulkUpdateModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Bulk Update Prices</h3>
                <span class="close" onclick="closeModal('bulkUpdateModal')">&times;</span>
            </div>
            <div class="modal-body">
                <form id="bulkUpdateForm">
                    <div class="form-group">
                        <label for="bulkFile">Upload CSV File</label>
                        <input type="file" id="bulkFile" accept=".csv" required>
                        <small>Upload a CSV file with crop, market, price, and date columns</small>
                    </div>
                    <div class="form-group">
                        <label for="bulkDate">Update Date</label>
                        <input type="date" id="bulkDate" required>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('bulkUpdateModal')">Cancel</button>
                <button class="btn btn-primary" onclick="uploadBulkPrices()">Upload & Update</button>
            </div>
        </div>
    </div>

</asp:Content>

