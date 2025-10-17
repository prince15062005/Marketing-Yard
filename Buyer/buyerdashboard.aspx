<%@ Page Title="" Language="C#" MasterPageFile="~/Buyer/buyerdashboard.Master" AutoEventWireup="true" CodeBehind="buyerdashboard.aspx.cs" Inherits="Marketing_Yard.Buyer.buyerdashboard1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <main>
        <!-- Dashboard Header -->
        <section class="dashboard-header">
            <div class="container">
                <h1><i class="fas fa-tachometer-alt"></i>Buyer Dashboard</h1>
                <p>
                    Discover quality crops, track market trends, and connect directly with farmers for the best deals
                </p>
            </div>
        </section>

        <!-- Dashboard Navigation -->
        <section class="dashboard-nav">
            <div class="container">
                <ul>
                    <li><a href="cart.aspx" class="dashboard-tab" data-tab="my-interests"><i class="fas fa-heart"></i>Cart List </a></li>
                </ul>
            </div>
        </section>
        <div class="container">
            <!-- Overview Tab -->
            <asp:DataList ID="DataList1" runat="server" Width="473px" RepeatDirection="Horizontal" OnItemCommand="DataList1_ItemCommand">
                <ItemTemplate>
                    Crop Type:
                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("Croptype") %>'></asp:Label>
                    &nbsp;&nbsp;&nbsp;
                    <br />
                    Variety:
                    <asp:Label ID="Label3" runat="server" Text='<%# Eval("Variety") %>'></asp:Label>
                    &nbsp;<br />
                    Price Per KG:
                    <asp:Label ID="Label4" runat="server" Text='<%# Eval("Priceperkg") %>'></asp:Label>
                    &nbsp;
                    <br />
                    <asp:LinkButton ID="btnview" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_view">View Detail</asp:LinkButton>
                    <br />
                    <asp:LinkButton ID="lbatl" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_add">Add to Cart</asp:LinkButton>
                </ItemTemplate>
            </asp:DataList>
            <!-- Quick Actions -->

        </div>

        <!-- Browse Crops Tab -->
        <div id="browse-crops" class="tab-content">
            <div class="card">
                <div class="card-header">
                    <h3><i class="fas fa-search"></i>Browse Available Crops</h3>
                </div>

                <!-- Search and Filters -->
                <div class="search-filters">
                    <div class="filter-row">
                        <div class="form-group">
                            <label for="search-crop-type">
                                Crop Type</label>
                            <select id="search-crop-type" class="form-control">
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
                            <label for="search-location">
                                Location</label>
                            <input type="text" id="search-location" class="form-control" placeholder="Enter location">
                        </div>
                        <div class="form-group">
                            <label for="min-price">
                                Min Price (₹/Kg)</label>
                            <input type="number" id="min-price" class="form-control" min="0" step="0.1">
                        </div>
                        <div class="form-group">
                            <label for="max-price">
                                Max Price (₹/Kg)</label>
                            <input type="number" id="max-price" class="form-control" min="0" step="0.1">
                        </div>
                    </div>
                    <div class="text-center">
                        <button class="btn btn-primary" onclick="searchCrops()">
                            <i class="fas fa-search"></i>Search
                        </button>
                        <button class="btn btn-outline" onclick="clearFilters()">
                            <i class="fas fa-times"></i>Clear
                        </button>
                    </div>
                </div>
                <div id="crops-results">
                    <!-- Search results will be loaded here -->
                </div>
            </div>
        </div>

        <!-- My Interests Tab -->
        <div id="my-interests" class="tab-content">
            <div class="card">
                <div class="card-header">
                    <h3><i class="fas fa-heart"></i>Crops Matching Your Interests</h3>
                    <small>Based on your selected crop preferences</small>
                </div>
                <div id="interested-crops-list">
                    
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
                                <th>Available Quantity</th>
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

        <!-- My Orders Tab -->
        <div id="my-orders" class="tab-content">
            <div class="card">
                <div class="card-header d-flex justify-between align-center">
                    <h3><i class="fas fa-shopping-bag"></i>My Orders</h3>
                    <div class="order-filters">
                        <select id="order-status-filter" class="form-control" onchange="filterOrders()">
                            <option value="all">All Orders</option>
                            <option value="pending">Pending</option>
                            <option value="confirmed">Confirmed</option>
                            <option value="shipped">Shipped</option>
                            <option value="delivered">Delivered</option>
                            <option value="cancelled">Cancelled</option>
                        </select>
                        <input type="text" id="order-search" class="form-control" placeholder="Search orders..." onkeyup="searchOrders()">
                    </div>
                </div>
                <div class="table-responsive">
                    <table class="orders-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Date</th>
                                <th>Farmer</th>
                                <th>Crop</th>
                                <th>Quantity</th>
                                <th>Amount</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="orders-list">
                            <!-- Orders will be loaded here -->
                        </tbody>
                    </table>
                </div>
                <div class="pagination" id="orders-pagination">
                    <!-- Pagination will be added here -->
                </div>
            </div>
        </div>

        <!-- Profile Tab -->
        <div id="profile" class="tab-content">
            <div class="card">
                <div class="card-header">
                    <h3><i class="fas fa-user"></i>My Profile</h3>
                </div>
                <div class="profile-container">
                    <div class="profile-sidebar">
                        <div class="profile-picture">
                            <img src="https://via.placeholder.com/150" alt="Profile Picture" id="profile-image">
                            <button class="btn btn-sm btn-outline" onclick="document.getElementById('profile-image-input').click()">
                                <i class="fas fa-camera"></i>Change
                            </button>
                            <input type="file" id="profile-image-input" style="display: none;" accept="image/*">
                        </div>
                        <div class="profile-menu">
                            <a href="#" class="active" data-tab="profile-info"><i class="fas fa-user"></i>Personal Info</a> <a href="#" data-tab="security"><i class="fas fa-lock"></i>Security</a> <a href="#" data-tab="addresses"><i class="fas fa-map-marker-alt"></i>My Addresses</a> <a href="#" data-tab="preferences"><i class="fas fa-cog"></i>Preferences</a> <a href="#" data-tab="payment-methods"><i class="fas fa-credit-card"></i>Payment Methods</a>
                        </div>
                    </div>
                    <div class="profile-content">
                        <!-- Personal Information Section -->
                        <div id="profile-info" class="profile-section active">
                            <h4>Personal Information</h4>
                            <form id="profile-form">
                                <div class="form-row">
                                    <div class="form-group">
                                        <label for="first-name">
                                            First Name</label>
                                        <input type="text" id="first-name" class="form-control" required>
                                    </div>
                                    <div class="form-group">
                                        <label for="last-name">
                                            Last Name</label>
                                        <input type="text" id="last-name" class="form-control" required>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label for="email">
                                        Email Address</label>
                                    <input type="email" id="email" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="phone">
                                        Phone Number</label>
                                    <input type="tel" id="phone" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="business-name">
                                        Business Name (Optional)</label>
                                    <input type="text" id="business-name" class="form-control">
                                </div>
                                <div class="form-group">
                                    <label for="gst-number">
                                        GST Number (Optional)</label>
                                    <input type="text" id="gst-number" class="form-control">
                                </div>
                                <button type="submit" class="btn btn-primary">
                                    Save Changes
                                </button>
                            </form>
                        </div>

                        <!-- Security Section -->
                        <div id="security" class="profile-section">
                            <h4>Security Settings</h4>
                            <form id="change-password-form">
                                <div class="form-group">
                                    <label for="current-password">
                                        Current Password</label>
                                    <input type="password" id="current-password" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="new-password">
                                        New Password</label>
                                    <input type="password" id="new-password" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="confirm-password">
                                        Confirm New Password</label>
                                    <input type="password" id="confirm-password" class="form-control" required>
                                </div>
                                <button type="submit" class="btn btn-primary">
                                    Update Password
                                </button>
                            </form>
                            <div class="security-options mt-4">
                                <h5>Two-Factor Authentication</h5>
                                <div class="d-flex justify-between align-center">
                                    <span>Two-Factor Authentication (2FA)</span>
                                    <label class="switch">
                                        <input type="checkbox" id="enable-2fa">
                                        <span class="slider round"></span>
                                    </label>
                                    &nbsp;
                                </div>
                                <p class="text-muted small">
                                    Add an extra layer of security to your account
                                </p>
                            </div>
                        </div>

                        <!-- Addresses Section -->
                        <div id="addresses" class="profile-section">
                            <div class="d-flex justify-between align-center mb-3">
                                <h4>Saved Addresses</h4>
                                <button class="btn btn-primary btn-sm" onclick="showAddAddressForm()">
                                    <i class="fas fa-plus"></i>Add New Address
                                </button>
                            </div>
                            <div class="addresses-grid" id="addresses-list">
                                <!-- Addresses will be loaded here -->
                            </div>
                        </div>

                        <!-- Preferences Section -->
                        <div id="preferences" class="profile-section">
                            <h4>Notification Preferences</h4>
                            <form id="notification-preferences">
                                <div class="form-group">
                                    <label class="checkbox-container">
                                        <input type="checkbox" checked="checked" name="email-notifications">
                                        <span class="checkmark"></span>Email Notifications
                                    </label>
                                    &nbsp;
                                </div>
                                <div class="form-group">
                                    <label class="checkbox-container">
                                        <input type="checkbox" checked="checked" name="sms-notifications">
                                        <span class="checkmark"></span>SMS Notifications
                                    </label>
                                    &nbsp;
                                </div>
                                <div class="form-group">
                                    <label class="checkbox-container">
                                        <input type="checkbox" name="promotional-emails">
                                        <span class="checkmark"></span>Promotional Emails
                                    </label>
                                    &nbsp;
                                </div>
                                <button type="submit" class="btn btn-primary">
                                    Save Preferences
                                </button>
                            </form>
                        </div>

                        <!-- Payment Methods Section -->
                        <div id="payment-methods" class="profile-section">
                            <div class="d-flex justify-between align-center mb-3">
                                <h4>Payment Methods</h4>
                                <button class="btn btn-primary btn-sm" onclick="showAddPaymentMethod()">
                                    <i class="fas fa-plus"></i>Add Payment Method
                                </button>
                            </div>
                            <div class="payment-methods-grid" id="payment-methods-list">
                                <!-- Payment methods will be loaded here -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        </div>
    </main>
</asp:Content>


