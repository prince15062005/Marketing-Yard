<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Index.Master" AutoEventWireup="true" CodeBehind="profile.aspx.cs" Inherits="Marketing_Yard.admin.profile" %>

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
                <h1>Admin Profile</h1>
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
                    <h2>My Profile</h2>
                    <p>Manage your account information and preferences</p>
                </div>
                <div class="page-actions">
                    <button class="btn btn-primary" onclick="saveProfile()">
                        <i class="fas fa-save"></i>Save Changes
                    </button>
                </div>
            </div>

            <!-- Profile Content -->
            <div class="profile-container">
                <!-- Profile Overview -->
                <div class="profile-overview">
                    <div class="profile-avatar">
                        <div class="avatar-container">
                            <i class="fas fa-user-circle"></i>
                            <button class="avatar-upload" onclick="uploadAvatar()">
                                <i class="fas fa-camera"></i>
                            </button>
                        </div>
                    </div>
                    <div class="profile-info">
                        <h3>Admin User</h3>
                        <p class="profile-role">System Administrator</p>
                        <p class="profile-email">admin@rajkotmarketingyard.com</p>
                        <p class="profile-joined">Member since: January 2024</p>
                    </div>
                </div>

                <!-- Profile Tabs -->
                <div class="profile-tabs">
                    <button class="tab-button active" onclick="showProfileTab('personal')">
                        <i class="fas fa-user"></i>Personal Information
                    </button>
                    <button class="tab-button" onclick="showProfileTab('security')">
                        <i class="fas fa-shield-alt"></i>Security
                    </button>
                    <button class="tab-button" onclick="showProfileTab('preferences')">
                        <i class="fas fa-cog"></i>Preferences
                    </button>
                    <button class="tab-button" onclick="showProfileTab('activity')">
                        <i class="fas fa-chart-line"></i>Activity
                    </button>
                </div>

                <div class="profile-content">
                    <!-- Personal Information Tab -->
                    <div id="personal" class="tab-content active">
                        <div class="settings-section">
                            <h4>Personal Information</h4>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="firstName">First Name</label>
                                    <input type="text" id="firstName" value="Admin">
                                </div>
                                <div class="form-group">
                                    <label for="lastName">Last Name</label>
                                    <input type="text" id="lastName" value="User">
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="email">Email Address</label>
                                <input type="email" id="email" value="admin@rajkotmarketingyard.com">
                            </div>
                            <div class="form-group">
                                <label for="phone">Phone Number</label>
                                <input type="tel" id="phone" value="+91 98765 43210">
                            </div>
                            <div class="form-group">
                                <label for="department">Department</label>
                                <input type="text" id="department" value="System Administration">
                            </div>
                            <div class="form-group">
                                <label for="bio">Bio</label>
                                <textarea id="bio" rows="4" placeholder="Tell us about yourself...">System administrator for Rajkot Marketing Yard platform.</textarea>
                            </div>
                        </div>
                    </div>

                    <!-- Security Tab -->
                    <div id="security" class="tab-content">
                        <div class="settings-section">
                            <h4>Security Settings</h4>
                            <div class="form-group">
                                <label for="currentPassword">Current Password</label>
                                <input type="password" id="currentPassword" placeholder="Enter current password">
                            </div>
                            <div class="form-group">
                                <label for="newPassword">New Password</label>
                                <input type="password" id="newPassword" placeholder="Enter new password">
                            </div>
                            <div class="form-group">
                                <label for="confirmPassword">Confirm New Password</label>
                                <input type="password" id="confirmPassword" placeholder="Confirm new password">
                            </div>
                            <div class="form-group">
                                <label>
                                    <input type="checkbox" id="twoFactorAuth" checked>
                                    Enable Two-Factor Authentication
                                </label>
                            </div>
                            <button class="btn btn-secondary" onclick="changePassword()">
                                <i class="fas fa-key"></i>Change Password
                            </button>
                        </div>

                        <div class="settings-section">
                            <h4>Login Sessions</h4>
                            <div class="session-list">
                                <div class="session-item">
                                    <div class="session-info">
                                        <div class="session-device">
                                            <i class="fas fa-desktop"></i>
                                            <span>Windows Desktop - Chrome</span>
                                        </div>
                                        <div class="session-details">
                                            <span>Current Session</span>
                                            <small>Last active: Just now</small>
                                        </div>
                                    </div>
                                    <div class="session-actions">
                                        <span class="status-badge active">Active</span>
                                    </div>
                                </div>
                                <div class="session-item">
                                    <div class="session-info">
                                        <div class="session-device">
                                            <i class="fas fa-mobile-alt"></i>
                                            <span>iPhone - Safari</span>
                                        </div>
                                        <div class="session-details">
                                            <span>Mobile Session</span>
                                            <small>Last active: 2 hours ago</small>
                                        </div>
                                    </div>
                                    <div class="session-actions">
                                        <button class="btn btn-sm btn-danger" onclick="terminateSession(1)">
                                            <i class="fas fa-times"></i>Terminate
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Preferences Tab -->
                    <div id="preferences" class="tab-content">
                        <div class="settings-section">
                            <h4>Display Preferences</h4>
                            <div class="form-group">
                                <label for="theme">Theme</label>
                                <select id="theme">
                                    <option value="light" selected>Light Theme</option>
                                    <option value="dark">Dark Theme</option>
                                    <option value="auto">Auto (System)</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label for="language">Language</label>
                                <select id="language">
                                    <option value="en" selected>English</option>
                                    <option value="hi">Hindi</option>
                                    <option value="gu">Gujarati</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label for="timezone">Timezone</label>
                                <select id="timezone">
                                    <option value="Asia/Kolkata" selected>Asia/Kolkata (IST)</option>
                                    <option value="UTC">UTC</option>
                                    <option value="America/New_York">America/New_York</option>
                                </select>
                            </div>
                        </div>

                        <div class="settings-section">
                            <h4>Notification Preferences</h4>
                            <div class="form-group">
                                <label>
                                    <input type="checkbox" id="emailNotif" checked>
                                    Email Notifications
                                </label>
                            </div>
                            <div class="form-group">
                                <label>
                                    <input type="checkbox" id="smsNotif">
                                    SMS Notifications
                                </label>
                            </div>
                            <div class="form-group">
                                <label>
                                    <input type="checkbox" id="pushNotif" checked>
                                    Push Notifications
                                </label>
                            </div>
                            <div class="form-group">
                                <label for="notifFrequency">Notification Frequency</label>
                                <select id="notifFrequency">
                                    <option value="immediate" selected>Immediate</option>
                                    <option value="hourly">Hourly</option>
                                    <option value="daily">Daily</option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <!-- Activity Tab -->
                    <div id="activity" class="tab-content">
                        <div class="settings-section">
                            <h4>Recent Activity</h4>
                            <div class="activity-list">
                                <div class="activity-item">
                                    <div class="activity-icon">
                                        <i class="fas fa-user-plus"></i>
                                    </div>
                                    <div class="activity-content">
                                        <div class="activity-title">New user registered</div>
                                        <div class="activity-details">Farmer John Doe registered to the platform</div>
                                        <div class="activity-time">2 hours ago</div>
                                    </div>
                                </div>
                                <div class="activity-item">
                                    <div class="activity-icon">
                                        <i class="fas fa-chart-line"></i>
                                    </div>
                                    <div class="activity-content">
                                        <div class="activity-title">Market prices updated</div>
                                        <div class="activity-details">Updated prices for wheat and rice crops</div>
                                        <div class="activity-time">4 hours ago</div>
                                    </div>
                                </div>
                                <div class="activity-item">
                                    <div class="activity-icon">
                                        <i class="fas fa-bullhorn"></i>
                                    </div>
                                    <div class="activity-content">
                                        <div class="activity-title">Announcement published</div>
                                        <div class="activity-details">Published new announcement about crop season</div>
                                        <div class="activity-time">1 day ago</div>
                                    </div>
                                </div>
                                <div class="activity-item">
                                    <div class="activity-icon">
                                        <i class="fas fa-cog"></i>
                                    </div>
                                    <div class="activity-content">
                                        <div class="activity-title">Settings updated</div>
                                        <div class="activity-details">Updated email notification settings</div>
                                        <div class="activity-time">2 days ago</div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="settings-section">
                            <h4>Login History</h4>
                            <div class="admin-table">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Date & Time</th>
                                            <th>IP Address</th>
                                            <th>Device</th>
                                            <th>Status</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>2024-01-15 10:30 AM</td>
                                            <td>192.168.1.100</td>
                                            <td>Windows Desktop - Chrome</td>
                                            <td><span class="status-badge active">Success</span></td>
                                        </tr>
                                        <tr>
                                            <td>2024-01-15 08:15 AM</td>
                                            <td>192.168.1.100</td>
                                            <td>iPhone - Safari</td>
                                            <td><span class="status-badge active">Success</span></td>
                                        </tr>
                                        <tr>
                                            <td>2024-01-14 11:45 PM</td>
                                            <td>203.45.67.89</td>
                                            <td>Unknown Device</td>
                                            <td><span class="status-badge inactive">Failed</span></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>
    </div>

</asp:Content>

