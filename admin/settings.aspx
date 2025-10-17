<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Index.Master" AutoEventWireup="true" CodeBehind="settings.aspx.cs" Inherits="Marketing_Yard.admin.settings" %>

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
                <h1>Settings</h1>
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
                    <h2>System Settings</h2>
                    <p>Configure system preferences and settings</p>
                </div>
                <div class="page-actions">
                    <button class="btn btn-primary" onclick="saveAllSettings()">
                        <i class="fas fa-save"></i>Save All Settings
                    </button>
                </div>
            </div>

            <!-- Settings Tabs -->
            <div class="settings-container">
                <div class="settings-tabs">
                    <button class="tab-button active" onclick="showTab('general')">
                        <i class="fas fa-cog"></i>General
                    </button>
                    <button class="tab-button" onclick="showTab('email')">
                        <i class="fas fa-envelope"></i>Email
                    </button>
                    <button class="tab-button" onclick="showTab('security')">
                        <i class="fas fa-shield-alt"></i>Security
                    </button>
                    <button class="tab-button" onclick="showTab('notifications')">
                        <i class="fas fa-bell"></i>Notifications
                    </button>
                    <button class="tab-button" onclick="showTab('backup')">
                        <i class="fas fa-database"></i>Backup
                    </button>
                </div>

                <div class="settings-content">
                    <!-- General Settings -->
                    <div id="general" class="tab-content active">
                        <div class="settings-section">
                            <h4>General Settings</h4>
                            <div class="form-group">
                                <label for="siteName">Site Name</label>
                                <input type="text" id="siteName" value="Rajkot Marketing Yard">
                            </div>
                            <div class="form-group">
                                <label for="siteDescription">Site Description</label>
                                <textarea id="siteDescription" rows="3">Connecting farmers and buyers for better agricultural trade</textarea>
                            </div>
                            <div class="form-group">
                                <label for="timezone">Timezone</label>
                                <select id="timezone">
                                    <option value="Asia/Kolkata" selected>Asia/Kolkata (IST)</option>
                                    <option value="UTC">UTC</option>
                                    <option value="America/New_York">America/New_York</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label for="dateFormat">Date Format</label>
                                <select id="dateFormat">
                                    <option value="dd/mm/yyyy" selected>DD/MM/YYYY</option>
                                    <option value="mm/dd/yyyy">MM/DD/YYYY</option>
                                    <option value="yyyy-mm-dd">YYYY-MM-DD</option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <!-- Email Settings -->
                    <div id="email" class="tab-content">
                        <div class="settings-section">
                            <h4>Email Settings</h4>
                            <div class="form-group">
                                <label for="smtpHost">SMTP Host</label>
                                <input type="text" id="smtpHost" value="smtp.gmail.com">
                            </div>
                            <div class="form-group">
                                <label for="smtpPort">SMTP Port</label>
                                <input type="number" id="smtpPort" value="587">
                            </div>
                            <div class="form-group">
                                <label for="smtpUsername">SMTP Username</label>
                                <input type="email" id="smtpUsername" value="admin@rajkotmarketingyard.com">
                            </div>
                            <div class="form-group">
                                <label for="smtpPassword">SMTP Password</label>
                                <input type="password" id="smtpPassword" value="********">
                            </div>
                            <div class="form-group">
                                <label for="fromEmail">From Email</label>
                                <input type="email" id="fromEmail" value="noreply@rajkotmarketingyard.com">
                            </div>
                            <div class="form-group">
                                <label for="fromName">From Name</label>
                                <input type="text" id="fromName" value="Rajkot Marketing Yard">
                            </div>
                            <button class="btn btn-secondary" onclick="testEmailSettings()">
                                <i class="fas fa-paper-plane"></i>Test Email Settings
                            </button>
                        </div>
                    </div>

                    <!-- Security Settings -->
                    <div id="security" class="tab-content">
                        <div class="settings-section">
                            <h4>Security Settings</h4>
                            <div class="form-group">
                                <label for="sessionTimeout">Session Timeout (minutes)</label>
                                <input type="number" id="sessionTimeout" value="30">
                            </div>
                            <div class="form-group">
                                <label for="maxLoginAttempts">Maximum Login Attempts</label>
                                <input type="number" id="maxLoginAttempts" value="5">
                            </div>
                            <div class="form-group">
                                <label for="passwordMinLength">Minimum Password Length</label>
                                <input type="number" id="passwordMinLength" value="8">
                            </div>
                            <div class="form-group">
                                <label>
                                    <input type="checkbox" id="requireStrongPassword" checked>
                                    Require Strong Password
                                </label>
                            </div>
                            <div class="form-group">
                                <label>
                                    <input type="checkbox" id="enableTwoFactor" checked>
                                    Enable Two-Factor Authentication
                                </label>
                            </div>
                            <div class="form-group">
                                <label>
                                    <input type="checkbox" id="enableCaptcha" checked>
                                    Enable CAPTCHA on Login
                                </label>
                            </div>
                        </div>
                    </div>

                    <!-- Notification Settings -->
                    <div id="notifications" class="tab-content">
                        <div class="settings-section">
                            <h4>Notification Settings</h4>
                            <div class="form-group">
                                <label>
                                    <input type="checkbox" id="emailNotifications" checked>
                                    Enable Email Notifications
                                </label>
                            </div>
                            <div class="form-group">
                                <label>
                                    <input type="checkbox" id="smsNotifications">
                                    Enable SMS Notifications
                                </label>
                            </div>
                            <div class="form-group">
                                <label>
                                    <input type="checkbox" id="pushNotifications" checked>
                                    Enable Push Notifications
                                </label>
                            </div>
                            <div class="form-group">
                                <label for="notificationFrequency">Notification Frequency</label>
                                <select id="notificationFrequency">
                                    <option value="immediate" selected>Immediate</option>
                                    <option value="hourly">Hourly</option>
                                    <option value="daily">Daily</option>
                                    <option value="weekly">Weekly</option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <!-- Backup Settings -->
                    <div id="backup" class="tab-content">
                        <div class="settings-section">
                            <h4>Backup Settings</h4>
                            <div class="form-group">
                                <label>
                                    <input type="checkbox" id="autoBackup" checked>
                                    Enable Automatic Backup
                                </label>
                            </div>
                            <div class="form-group">
                                <label for="backupFrequency">Backup Frequency</label>
                                <select id="backupFrequency">
                                    <option value="daily" selected>Daily</option>
                                    <option value="weekly">Weekly</option>
                                    <option value="monthly">Monthly</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label for="backupRetention">Backup Retention (days)</label>
                                <input type="number" id="backupRetention" value="30">
                            </div>
                            <div class="form-group">
                                <label for="backupLocation">Backup Location</label>
                                <input type="text" id="backupLocation" value="/backups/">
                            </div>
                            <div class="backup-actions">
                                <button class="btn btn-primary" onclick="createBackup()">
                                    <i class="fas fa-download"></i>Create Backup Now
                                </button>
                                <button class="btn btn-secondary" onclick="restoreBackup()">
                                    <i class="fas fa-upload"></i>Restore from Backup
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>
    </div>


</asp:Content>

