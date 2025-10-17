<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Register.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Marketing_Yard.admin.Register1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <body>
        <div class="auth-container">
            <div class="auth-card">
                <div class="auth-header">
                    <h1>Create Admin Account</h1>
                    <p>
                        Register for admin access
                    </p>
                </div>
                <div class="auth-body">
                    <form id="registerForm" action="#" method="POST">
                        <div class="form-group">
                            <label for="fullName">
                                Full Name</label>
                            <%--<input type="text" id="fullName" name="fullName" class="form-control" placeholder="Enter your full name" required>--%>
                            <asp:TextBox ID="fullName" class="form-control" placeholder="Enter your full name" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="email">
                                Email Address</label>
                            <%--<input type="email" id="email" name="email" class="form-control" placeholder="Enter your email" required>--%>
                            <asp:TextBox ID="email" class="form-control" placeholder="Enter your email" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="username">
                                Username</label>
                            <%--<input type="text" id="username" name="username" class="form-control" placeholder="Choose a username" required>--%>
                            <asp:TextBox ID="username" class="form-control" placeholder="Choose a username" runat="server"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="password">
                                Password</label>
                            <div style="position: relative;">
                                <%--<input type="password" id="password" name="password" class="form-control" placeholder="Create a password" required>--%>
                                <asp:TextBox ID="password" class="form-control" placeholder="Create a password" runat="server" TextMode="Password"></asp:TextBox>
                                <%--<button type="button" class="toggle-password"
                                    style="position: absolute; right: 1rem; top: 50%; transform: translateY(-50%); background: none; border: none; color: var(--gray-500); cursor: pointer;"
                                    aria-label="Toggle password visibility">
                                    <i class="far fa-eye"></i>
                                </button>--%>
                            </div>
                            <small style="display: block; margin-top: 0.5rem; color: var(--gray-500); font-size: 0.8125rem;">Must be at least 8 characters long </small>
                        </div>
                        <div class="form-group">
                            <label for="confirmPassword">
                                Confirm Password</label>
                            <div style="position: relative;">
                                <%--<input type="password" id="confirmPassword" name="confirmPassword"
                                    class="form-control" placeholder="Confirm your password" required>
                                <button type="button" class="toggle-confirm-password"
                                    style="position: absolute; right: 1rem; top: 50%; transform: translateY(-50%); background: none; border: none; color: var(--gray-500); cursor: pointer;"
                                    aria-label="Toggle password visibility">
                                    <i class="far fa-eye"></i>
                                </button>--%>
                                <asp:TextBox ID="confirmPassword" class="form-control" placeholder="Confirm your password" runat="server" TextMode="Password"></asp:TextBox>
                            </div>
                        </div>
                        <%-- <div class="form-group" style="margin: 1.5rem 0;">
                            <div style="display: flex; align-items: flex-start;">
                                <input type="checkbox" id="terms" name="terms" required
                                    style="width: 1.25rem; height: 1.25rem; margin: 0.25rem 0.5rem 0 0; accent-color: var(--primary-500);">
                                <label for="terms" style="font-size: 0.9375rem; color: var(--gray-700); line-height: 1.5; cursor: pointer;">
                                    I agree to the <a href="#" style="color: var(--primary-600); text-decoration: none; font-weight: 500;">Terms of Service</a> and <a href="#" style="color: var(--primary-600); text-decoration: none; font-weight: 500;">Privacy Policy</a>
                                </label>
                            </div>
                        </div>--%>
                        <%-- <button type="submit" class="btn btn-primary"
                            style="display: block; width: 100%; padding: 0.75rem; font-size: 1rem; font-weight: 500; border: none; border-radius: 0.375rem; background: var(--primary-600); color: white; cursor: pointer; transition: background-color 0.2s;">
                            Create Account
                        </button>--%>
                        <asp:Button ID="btnsubmit" runat="server" Text="Create Account" Style="display: block; width: 100%; padding: 0.75rem; font-size: 1rem; font-weight: 500; border: none; border-radius: 0.375rem; background: var(--primary-600); color: white; cursor: pointer; transition: background-color 0.2s;" OnClick="btnsubmit_Click" />
                        <div style="margin-top: 2rem; text-align: center;">
                            <p style="color: var(--gray-600); font-size: 0.9375rem; margin: 0;">
                                Already have an account? <a href="Login.aspx" style="color: var(--primary-600); text-decoration: none; font-weight: 500;">Sign in </a>
                            </p>
                        </div>
                    </form>
                </div>
                <div class="auth-footer">
                    <p>
                        &copy; 2025 Rajkot Marketing Yard. All rights reserved.
                    </p>
                </div>
            </div>
        </div>
</asp:Content>

