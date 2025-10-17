<%@ Page Title="" Language="C#" MasterPageFile="~/Index.Master" AutoEventWireup="true" CodeBehind="searchcrops.aspx.cs" Inherits="Marketing_Yard.searchcrops" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <main>
        <!-- Page Header -->
        <section class="hero" style="min-height: auto; padding: 40px 0;">
            <div class="container">
                <div class="text-center">
                    <h1><i class="fas fa-search"></i>Search Crops</h1>
                    <p>Find fresh crops directly from farmers in Rajkot and surrounding areas</p>
                </div>
            </div>
        </section>

        <div class="container">
            <!-- Search and Filters -->
            <div class="card">
                <div class="card-header">
                    <h3><i class="fas fa-filter"></i>Search & Filter Crops</h3>
                </div>

                <div class="search-filters">
                    <div class="filter-row">
                        <div class="form-group">
                            <label for="crop-type">Crop Type</label>
                            <select id="crop-type" class="form-control">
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
                            <label for="location">Location</label>
                            <input type="text" id="location" class="form-control" placeholder="Enter village, city or district">
                        </div>

                        <div class="form-group">
                            <label for="min-price">Min Price (₹/Kg)</label>
                            <input type="number" id="min-price" class="form-control" min="0" step="0.1" placeholder="0">
                        </div>

                        <div class="form-group">
                            <label for="max-price">Max Price (₹/Kg)</label>
                            <input type="number" id="max-price" class="form-control" min="0" step="0.1" placeholder="1000">
                        </div>
                    </div>

                    <div class="filter-row">
                        <div class="form-group">
                            <label for="min-quantity">Min Quantity</label>
                            <input type="number" id="min-quantity" class="form-control" min="0" step="0.1" placeholder="0">
                        </div>

                        <div class="form-group">
                            <label for="unit">Unit</label>
                            <select id="unit" class="form-control">
                                <option value="">Any Unit</option>
                                <option value="Kg">Kilogram (Kg)</option>
                                <option value="Quintal">Quintal</option>
                                <option value="Ton">Ton</option>
                                <option value="Bag">Bag</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="sort-by">Sort By</label>
                            <select id="sort-by" class="form-control">
                                <option value="date-desc">Newest First</option>
                                <option value="date-asc">Oldest First</option>
                                <option value="price-asc">Price: Low to High</option>
                                <option value="price-desc">Price: High to Low</option>
                                <option value="quantity-desc">Quantity: High to Low</option>
                                <option value="quantity-asc">Quantity: Low to High</option>
                            </select>
                        </div>

                        <div class="form-group d-flex align-center" style="gap: 0.5rem;">
                            <button class="btn btn-primary" onclick="searchCrops()">
                                <i class="fas fa-search"></i>Search
                            </button>
                            <button class="btn btn-outline" onclick="clearFilters()">
                                <i class="fas fa-times"></i>Clear
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Search Results -->
            <div class="card mt-3">
                <div class="card-header">
                    <h3><i class="fas fa-list"></i>Available Crops</h3>
                    <div id="results-count" class="text-info"></div>
                </div>

                <div id="search-results">
                    <!-- Search results will be loaded here -->
                </div>
            </div>

            <!-- Market Summary -->
            <div class="card mt-3">
                <div class="card-header">
                    <h3><i class="fas fa-chart-bar"></i>Market Summary</h3>
                </div>

                <div id="market-summary">
                    <!-- Market summary will be loaded here -->
                </div>
            </div>
        </div>

        <!-- Contact Modal -->
        <div id="contact-modal" class="modal" style="display: none;">
            <div class="modal-content">
                <div class="modal-header">
                    <h3><i class="fas fa-phone"></i>Contact Farmer</h3>
                    <span class="close" onclick="closeContactModal()">&times;</span>
                </div>
                <div class="modal-body">
                    <div id="farmer-contact-info">
                        <!-- Farmer contact info will be loaded here -->
                    </div>
                    <div class="mt-3">
                        <p class="text-info">
                            <i class="fas fa-info-circle"></i>
                            To contact the farmer, please call the number above or 
                        <a href="buyer-registration.html">register as a buyer</a> for more features.
                        </p>
                    </div>
                </div>
                <div class="modal-footer">
                    <button class="btn btn-secondary" onclick="closeContactModal()">Close</button>
                    <a href="buyer-registration.html" class="btn btn-primary">Register as Buyer</a>
                </div>
            </div>
        </div>
    </main>

</asp:Content>

