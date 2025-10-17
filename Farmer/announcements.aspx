<%@ Page Title="" Language="C#" MasterPageFile="~/Farmer/farmerdashboard.Master" AutoEventWireup="true" CodeBehind="announcements.aspx.cs" Inherits="Marketing_Yard.Farmer.announcements" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder2">
     <main>
     <!-- Page Header -->
     <section class="hero" style="min-height: auto; padding: 40px 0;">
         <div class="container">
             <div class="text-center">
                 <h1><i class="fas fa-bullhorn"></i> Announcements</h1>
                 <p>Stay updated with the latest news and information from Rajkot Marketing Yard</p>
             </div>
         </div>
     </section>

     <div class="container">
         <!-- Filter and Search -->
         <div class="card">
             <div class="card-header">
                 <h3><i class="fas fa-filter"></i> Filter Announcements</h3>
             </div>
             <div class="search-filters">
                 <div class="filter-row">
                     <div class="form-group">
                         <label for="search-text">Search</label>
                         <input type="text" id="search-text" class="form-control" placeholder="Search announcements...">
                     </div>
                     
                     <div class="form-group">
                         <label for="date-filter">Date Filter</label>
                         <select id="date-filter" class="form-control">
                             <option value="">All Dates</option>
                             <option value="today">Today</option>
                             <option value="week">This Week</option>
                             <option value="month">This Month</option>
                             <option value="year">This Year</option>
                         </select>
                     </div>
                     
                     <div class="form-group">
                         <label for="sort-order">Sort By</label>
                         <select id="sort-order" class="form-control">
                             <option value="newest">Newest First</option>
                             <option value="oldest">Oldest First</option>
                             <option value="title">Title A-Z</option>
                         </select>
                     </div>
                     
                     <div class="form-group d-flex align-center">
                         <button class="btn btn-outline" onclick="clearFilters()">
                             <i class="fas fa-times"></i> Clear
                         </button>
                     </div>
                 </div>
             </div>
         </div>

         <!-- Announcements List -->
         <div class="card mt-3">
             <div class="card-header">
                 <h3><i class="fas fa-list"></i> All Announcements</h3>
                 <div id="announcements-count" class="text-info"></div>
             </div>
             
             <div id="announcements-list">
                 <!-- Announcements will be loaded here -->
             </div>
         </div>

         <!-- Important Notice -->
         <div class="card mt-3" style="border-left: 4px solid #dc3545;">
             <div class="card-header" style="background: #f8d7da; color: #721c24;">
                 <h4><i class="fas fa-exclamation-triangle"></i> Important Notice</h4>
             </div>
             <div class="p-2">
                 <ul style="margin: 0; padding-left: 1.5rem;">
                     <li>All announcements are official communications from Rajkot Marketing Yard administration.</li>
                     <li>Please read announcements carefully as they may contain important updates about market operations.</li>
                     <li>For urgent matters, contact the administration directly through the contact page.</li>
                     <li>Market rates and policies mentioned in announcements are subject to change.</li>
                 </ul>
             </div>
         </div>

         <!-- Subscribe Section -->
         <div class="card mt-3" style="background: linear-gradient(135deg, #e3f2fd, #f3e5f5);">
             <div class="card-header" style="background: transparent; border-bottom: 1px solid #ddd;">
                 <h4><i class="fas fa-bell"></i> Stay Updated</h4>
             </div>
             <div class="p-3 text-center">
                 <p>Want to receive announcements directly? Register as a farmer or buyer to get notifications!</p>
                 <div style="gap: 1rem; display: flex; justify-content: center; flex-wrap: wrap;">
                     <a href="farmer-registration.html" class="btn btn-primary">
                         <i class="fas fa-user-plus"></i> Register as Farmer
                     </a>
                     <a href="buyer-registration.html" class="btn btn-secondary">
                         <i class="fas fa-user-plus"></i> Register as Buyer
                     </a>
                 </div>
             </div>
         </div>
     </div>
 </main>
</asp:Content>

