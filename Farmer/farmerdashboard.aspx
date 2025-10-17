<%@ Page Title="" Language="C#" MasterPageFile="~/Farmer/farmerdashboard.Master" AutoEventWireup="true" CodeBehind="farmerdashboard.aspx.cs" Inherits="Marketing_Yard.farmerdashboard1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <main>
                    <!-- Dashboard Header -->
                    <section class="dashboard-header">
                        <div class="container">
                            <h1><i class="fas fa-tachometer-alt"></i>Farmer Dashboard</h1>
                            <p>
                                Manage your crops, track market prices, and grow your farming business with our comprehensive tools</p>
                        </div>
    </section>

                    <!-- Dashboard Navigation -->
                    <section class="dashboard-nav">
                        <div class="container">
                            <ul>
                                <li><a href="#overview" class="dashboard-tab active" data-tab="overview"><i class="fas fa-chart-pie"></i>Overview </a></li>
                                <li><a href="#add-crop" class="dashboard-tab" data-tab="add-crop"><i class="fas fa-plus-circle"></i>Add Crop </a></li>
                                <li><a href="#my-crops" class="dashboard-tab" data-tab="my-crops"><i class="fas fa-list"></i>My Crops </a></li>
                                <li><a href="#market-prices" class="dashboard-tab" data-tab="market-prices"><i class="fas fa-chart-line"></i>Market Prices </a></li>
                                <li><a href="#orders" class="dashboard-tab" data-tab="orders"><i class="fas fa-shopping-cart"></i>Orders </a></li>
                                <li><a href="#analytics" class="dashboard-tab" data-tab="analytics"><i class="fas fa-chart-bar"></i>Analytics </a></li>
                                <li><a href="#profile" class="dashboard-tab" data-tab="profile"><i class="fas fa-user"></i>Profile </a></li>
                            </ul>
                        </div>
    </section>
    <div class="container">
                        <!-- Overview Tab -->
                        <div id="overview" class="tab-content active">
                            <div class="stats-grid">
                                <div class="stat-card">
                                    <div class="stat-header">
                                        <div class="stat-title">
                                            Total Crops Listed</div>
                                        <div class="stat-icon">
                                            <i class="fas fa-seedling"></i>
                                        </div>
                                    </div>
                                    <div class="stat-value" id="total-crops">
                                        12</div>
                                    <div class="stat-change">
                                        +2 from last month</div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-header">
                                        <div class="stat-title">
                                            Active Listings</div>
                                        <div class="stat-icon">
                                            <i class="fas fa-eye"></i>
                                        </div>
                                    </div>
                                    <div class="stat-value" id="active-crops">
                                        8</div>
                                    <div class="stat-change">
                                        +1 this week</div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-header">
                                        <div class="stat-title">
                                            Total Revenue</div>
                                        <div class="stat-icon">
                                            <i class="fas fa-rupee-sign"></i>
                                        </div>
                                    </div>
                                    <div class="stat-value" id="total-value">
                                        ₹45,000</div>
                                    <div class="stat-change">
                                        +15% from last month</div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-header">
                                        <div class="stat-title">
                                            Days Active</div>
                                        <div class="stat-icon">
                                            <i class="fas fa-calendar"></i>
                                        </div>
                                    </div>
                                    <div class="stat-value" id="days-active">
                                        45</div>
                                    <div class="stat-change">
                                        +5 this week</div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-header">
                                        <div class="stat-title">
                                            Pending Orders</div>
                                        <div class="stat-icon">
                                            <i class="fas fa-shopping-cart"></i>
                                        </div>
                                    </div>
                                    <div class="stat-value">
                                        3</div>
                                    <div class="stat-change">
                                        1 new today</div>
                                </div>
                                <div class="stat-card">
                                    <div class="stat-header">
                                        <div class="stat-title">
                                            Customer Rating</div>
                                        <div class="stat-icon">
                                            <i class="fas fa-star"></i>
                                        </div>
                                    </div>
                                    <div class="stat-value">
                                        4.8</div>
                                    <div class="stat-change">
                                        +0.2 from last week</div>
                                </div>
                            </div>

                            <!-- Recent Activity -->
                            <div class="card mt-3">
                                <div class="card-header">
                                    <h3><i class="fas fa-clock"></i>Recent Activity</h3>
                                </div>
                                <div id="recent-activity">
                                    <!-- Activity will be loaded here -->
                                </div>
                            </div>

                            <!-- Quick Actions -->
                            <div class="card mt-3">
                                <div class="card-header">
                                    <h3><i class="fas fa-bolt"></i>Quick Actions</h3>
                                </div>
                                <div class="p-2">
                                    <div class="d-flex justify-center" style="gap: 1rem; flex-wrap: wrap;">
                                        <button class="btn btn-primary" onclick="switchTab('add-crop')">
                                            <i class="fas fa-plus"></i>Add New Crop
                                        </button>
                                        <button class="btn btn-secondary" onclick="switchTab('my-crops')">
                                            <i class="fas fa-list"></i>View My Crops
                                        </button>
                                        <button class="btn btn-outline" onclick="switchTab('market-prices')">
                                            <i class="fas fa-chart-line"></i>Check Prices
                                        </button>
                                    </div>
                                </div>
                            </div>
        </div>

                        <!-- Add Crop Tab -->
                        <div id="add-crop" class="tab-content">
                            <div class="card">
                                <div class="card-header">
                                    <h3><i class="fas fa-plus-circle"></i>Add New Crop</h3>
                                </div>
                                <form id="add-crop-form">
                                    <div class="filter-row">
                                        <div class="form-group">
                                            <label for="crop-type">
                                            Crop Type *</label>
                                            <%--<select id="crop-type" name="cropType" class="form-control" required>
                                                <option value="">Select Crop Type</option>
                                                <option value="Wheat">Wheat</option>
                                                <option value="Rice">Rice</option>
                                                <option value="Cotton">Cotton</option>
                                                <option value="Groundnut">Groundnut</option>
                                                <option value="Sugarcane">Sugarcane</option>
                                                <option value="Onion">Onion</option>
                                                <option value="Potato">Potato</option>
                                                <option value="Tomato">Tomato</option>
                                                <option value="Chili">Chili</option>
                                                <option value="Turmeric">Turmeric</option>
                                                <option value="Other">Other</option>
                                            </select--%>
                                            <asp:DropDownList ID="croptype" runat="server">
                                                <asp:ListItem>Select Crop Type</asp:ListItem>
                                                <asp:ListItem>Wheat</asp:ListItem>
                                                <asp:ListItem>Rice</asp:ListItem>
                                                <asp:ListItem>Cotton</asp:ListItem>
                                                <asp:ListItem>Groundnut</asp:ListItem>
                                                <asp:ListItem>Sugarcane</asp:ListItem>
                                                <asp:ListItem>Onion</asp:ListItem>
                                                <asp:ListItem>Potato</asp:ListItem>
                                                <asp:ListItem>Tomato</asp:ListItem>
                                                <asp:ListItem>Chili</asp:ListItem>
                                                <asp:ListItem>Turmeric</asp:ListItem>
                                                <asp:ListItem>Other</asp:ListItem>
                                            </asp:DropDownList>
                                            <div id="crop-type-error" class="error-message" style="display: none;">
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="variety">
                                            Variety</label>
                                            <%--<input type="text" id="variety" name="variety" class="form-control" placeholder="e.g., HD-2967, Bt Cotton">--%>
                                            <asp:TextBox ID="variety" class="form-control" placeholder="e.g., HD-2967, Bt Cotton" runat="server"></asp:TextBox>
                                            <div id="variety-error" class="error-message" style="display: none;">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="filter-row">
                                        <div class="form-group">
                                            <label for="quantity">
                                            Quantity *</label>
                                            <%--<input type="number" id="quantity" name="quantity" class="form-control" min="1" step="0.1" required>--%>
                                            <asp:TextBox ID="quantity" class="form-control" min="1" step="0.1" runat="server"></asp:TextBox>
                                            <div id="quantity-error" class="error-message" style="display: none;">
                                            </div>
                                        </div>
                                        <%--<div class="form-group">
                                            <label for="unit">
                                            Unit *</label>
                                            <select id="unit" name="unit" class="form-control" required>
                                                <option value="">Select Unit</option>
                                                <option value="Kg">Kilogram (Kg)</option>
                                                <option value="Quintal">Quintal</option>
                                                <option value="Ton">Ton</option>
                                                <option value="Bag">Bag</option>
                                            </select>
                                            <div id="unit-error" class="error-message" style="display: none;">
                                            </div>
                                        </div>--%>
                                    </div>
                                    <div class="filter-row">
                                        <div class="form-group">
                                            <label for="price-per-kg">
                                            Price per Kg (₹) *</label>
                                            <%--<input type="number" id="price-per-kg" name="pricePerKg" class="form-control" min="1" step="0.1" required>--%>
                                            <asp:TextBox ID="priceperkg" class="form-control" min="1" step="0.1" runat="server"></asp:TextBox>
                                            <div id="price-per-kg-error" class="error-message" style="display: none;">
                                            </div>
                                            <small class="text-info">Market rate: <span id="market-rate">-</span></small>
                                        </div>
                                        <div class="form-group">
                                            <label for="harvest-date">
                                            Harvest Date *</label>
                                            <%--<input type="date" id="harvest-date" name="harvestDate" class="form-control" required>--%>
                                            <asp:TextBox ID="harvestdate" class="form-control" runat="server"></asp:TextBox>
                                            <div id="harvest-date-error" class="error-message" style="display: none;">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label for="location">
                                        Location *</label>
                                        <%--<input type="text" id="location" name="location" class="form-control" placeholder="Village, District" required>--%>
                                        <asp:TextBox ID="location"  class="form-control" placeholder="Village, District" runat="server"></asp:TextBox>
                                        <div id="location-error" class="error-message" style="display: none;">
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label for="description">
                                        Description</label>
                                        <%--<textarea id="description" name="description" class="form-control" rows="3" placeholder="Additional details about the crop quality, storage conditions, etc."></textarea>--%>
                                        <asp:TextBox ID="description" class="form-control" rows="3" placeholder="Additional details about the crop quality, storage conditions, etc." runat="server"></asp:TextBox>
                                        <div id="description-error" class="error-message" style="display: none;">
                                        </div>
                                    </div>
                                    <div id="add-crop-message" class="error-message" style="display: none;">
                                    </div>
                                   <%-- <button type="submit" class="btn btn-success">
                                        <i class="fas fa-plus"></i>Add Crop
                                    </button>--%>
                                    <asp:Button ID="btnaddcrop" class="btn btn-success" runat="server" Text="Add Crop" OnClick="btnaddcrop_Click" />
                                </form>
                            </div>
        </div>

                        <!-- My Crops Tab -->
                        <div id="my-crops" class="tab-content">
                            <div class="card">
                                <div class="card-header">
                                    <h3><i class="fas fa-list"></i>My Crops</h3>
                                    <div style="margin-left: auto;">
                                        <button class="btn btn-primary" onclick="switchTab('add-crop')">
                                            <i class="fas fa-plus"></i>Add New
                                        </button>
                                    </div>
                                </div>

                                <!-- Filters -->
                                <div class="search-filters">
                                    <div class="filter-row">
                                        <div class="form-group">
                                            <label for="filter-crop-type">
                                            Filter by Crop Type</label>
                                            <select id="filter-crop-type" class="form-control">
                                                <option value="">All Crops</option>
                                                <option value="Wheat">Wheat</option>
                                                <option value="Rice">Rice</option>
                                                <option value="Cotton">Cotton</option>
                                                <option value="Groundnut">Groundnut</option>
                                                <option value="Sugarcane">Sugarcane</option>
                                                <option value="Onion">Onion</option>
                                                <option value="Potato">Potato</option>
                                                <option value="Tomato">Tomato</option>
                                                <option value="Chili">Chili</option>
                                                <option value="Turmeric">Turmeric</option>
                                            </select>
                                        </div>
                                        <div class="form-group">
                                            <label for="filter-status">
                                            Filter by Status</label>
                                            <select id="filter-status" class="form-control">
                                                <option value="">All Status</option>
                                                <option value="available">Available</option>
                                                <option value="sold">Sold</option>
                                                <option value="expired">Expired</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="table-container">
                                    <table class="table" id="crops-table">
                                        <thead>
                                            <tr>
                                                <th>Crop Type</th>
                                                <th>Variety</th>
                                                <th>Quantity</th>
                                                <th>Price/Kg</th>
                                                <th>Total Value</th>
                                                <th>Status</th>
                                                <th>Date Added</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody id="crops-table-body">
                                            <!-- Crops will be loaded here -->
                                        </tbody>
                                    </table>
                                </div>
                            </div>
        </div>

                        <!-- Market Prices Tab -->
                        <div id="market-prices" class="tab-content">
                            <div class="card">
                                <div class="card-header">
                                    <h3><i class="fas fa-chart-line"></i>Current Market Prices</h3>
                                    <small>Updated daily by market administrators</small>
                                </div>
                                <div class="table-container">
                                    <table class="table" id="market-prices-table">
                                        <thead>
                                            <tr>
                                                <th>Crop Type</th>
                                                <th>Current Price (₹/Kg)</th>
                                                <th>Trend</th>
                                                <th>Last Updated</th>
                                            </tr>
                                        </thead>
                                        <tbody id="market-prices-body">
                                            <!-- Market prices will be loaded here -->
                                        </tbody>
                                    </table>
                                </div>
                            </div>
        </div>

                        <!-- Profile Tab -->
                        <div id="profile" class="tab-content">
                            <div class="card">
                                <div class="card-header">
                                    <h3><i class="fas fa-user"></i>Farmer Profile</h3>
                                </div>
                                <div id="farmer-profile">
                                    <!-- Profile will be loaded here -->
                                </div>
                            </div>
        </div>
    </div>
    </main>
</asp:Content>


