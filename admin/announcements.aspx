<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Index.Master" AutoEventWireup="true" CodeBehind="announcements.aspx.cs" Inherits="Marketing_Yard.admin.announcements" %>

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
                <h1>Announcements Management</h1>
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
                    <h2>Manage Announcements</h2>
                    <p>Create, edit, and manage system announcements</p>
                </div>
                <div class="page-actions">
                    <button class="btn btn-primary" onclick="showModal('newAnnouncementModal')">
                        <i class="fas fa-plus"></i>New Announcement
                    </button>
                </div>
            </div>

            <!-- Filters -->
            <div class="search-filter">
                <div class="filter-row">
                    <div class="filter-group">
                        <label for="statusFilter">Status</label>
                        <select id="statusFilter">
                            <option value="">All Status</option>
                            <option value="active">Active</option>
                            <option value="inactive">Inactive</option>
                            <option value="draft">Draft</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label for="typeFilter">Type</label>
                        <select id="typeFilter">
                            <option value="">All Types</option>
                            <option value="general">General</option>
                            <option value="important">Important</option>
                            <option value="urgent">Urgent</option>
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

            <!-- Announcements Table -->
            <div class="admin-table">
                <table>
                    <thead>
                        <tr>
                            <th>Title</th>
                            <th>Type</th>
                            <th>Status</th>
                            <th>Date Created</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Market Price Update - Wheat</td>
                            <td><span class="status-badge active">Important</span></td>
                            <td><span class="status-badge active">Active</span></td>
                            <td>2024-01-15</td>
                            <td>
                                <div class="action-buttons">
                                    <button class="btn btn-sm btn-primary" onclick="viewAnnouncement(1)">
                                        <i class="fas fa-eye"></i>View
                                    </button>
                                    <button class="btn btn-sm btn-secondary" onclick="editAnnouncement(1)">
                                        <i class="fas fa-edit"></i>Edit
                                    </button>
                                    <button class="btn btn-sm btn-danger" onclick="deleteAnnouncement(1)">
                                        <i class="fas fa-trash"></i>Delete
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td>New Registration Process</td>
                            <td><span class="status-badge pending">General</span></td>
                            <td><span class="status-badge active">Active</span></td>
                            <td>2024-01-14</td>
                            <td>
                                <div class="action-buttons">
                                    <button class="btn btn-sm btn-primary" onclick="viewAnnouncement(2)">
                                        <i class="fas fa-eye"></i>View
                                    </button>
                                    <button class="btn btn-sm btn-secondary" onclick="editAnnouncement(2)">
                                        <i class="fas fa-edit"></i>Edit
                                    </button>
                                    <button class="btn btn-sm btn-danger" onclick="deleteAnnouncement(2)">
                                        <i class="fas fa-trash"></i>Delete
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td>System Maintenance Notice</td>
                            <td><span class="status-badge inactive">Urgent</span></td>
                            <td><span class="status-badge inactive">Inactive</span></td>
                            <td>2024-01-13</td>
                            <td>
                                <div class="action-buttons">
                                    <button class="btn btn-sm btn-primary" onclick="viewAnnouncement(3)">
                                        <i class="fas fa-eye"></i>View
                                    </button>
                                    <button class="btn btn-sm btn-secondary" onclick="editAnnouncement(3)">
                                        <i class="fas fa-edit"></i>Edit
                                    </button>
                                    <button class="btn btn-sm btn-danger" onclick="deleteAnnouncement(3)">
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

    <!-- New Announcement Modal -->
    <div id="newAnnouncementModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Create New Announcement</h3>
                <span class="close" onclick="closeModal('newAnnouncementModal')">&times;</span>
            </div>
            <div class="modal-body">
                <form id="announcementForm">
                    <div class="form-group">
                        <label for="announcementTitle">Title</label>
                        <input type="text" id="announcementTitle" required>
                    </div>
                    <div class="form-group">
                        <label for="announcementType">Type</label>
                        <select id="announcementType" required>
                            <option value="general">General</option>
                            <option value="important">Important</option>
                            <option value="urgent">Urgent</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="announcementContent">Content</label>
                        <textarea id="announcementContent" rows="5" required></textarea>
                    </div>
                    <div class="form-group">
                        <label for="announcementStatus">Status</label>
                        <select id="announcementStatus" required>
                            <option value="active">Active</option>
                            <option value="inactive">Inactive</option>
                            <option value="draft">Draft</option>
                        </select>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('newAnnouncementModal')">Cancel</button>
                <button class="btn btn-primary" onclick="saveAnnouncement()">Save Announcement</button>
            </div>
        </div>
    </div>

    <!-- View Announcement Modal -->
    <div id="viewAnnouncementModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>View Announcement</h3>
                <span class="close" onclick="closeModal('viewAnnouncementModal')">&times;</span>
            </div>
            <div class="modal-body">
                <div id="announcementDetails">
                    <!-- Announcement details will be loaded here -->
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" onclick="closeModal('viewAnnouncementModal')">Close</button>
            </div>
        </div>
    </div>

</asp:Content>

