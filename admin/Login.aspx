<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Login.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Marketing_Yard.admin.Login1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Login - Rajkot Marketing Yard</title>
        <link rel="stylesheet" href="css/admin.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    </head>
    <body>
        <div class="auth-container">
            <div class="auth-card">
                <div class="auth-header">
                    <h1>Admin Login</h1>
                    <p>Access your admin dashboard</p>
                </div>

                <div class="auth-body">
                    <form id="loginForm" action="index.html" method="POST">
                        <div class="form-group">
                            <label for="username">Username</label>
                            <%--<input type="text" id="username" name="username" class="form-control" placeholder="Enter your username" required>--%>
                            <asp:TextBox ID="username" class="form-control" placeholder="Enter your username" runat="server"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 0.5rem;">
                                <label for="password">Password</label>
                                <%-- <a href="forgot-password.html" class="text-sm" style="color: var(--primary-600); text-decoration: none;">
                                Forgot password?
                            </a>--%>
                            </div>
                            <div style="position: relative;">
                                <%-- <input type="password" id="password" name="password" class="form-control" placeholder="Enter your password" required>--%>
                                <asp:TextBox ID="password" class="form-control" placeholder="Enter your password" runat="server" TextMode="Password"></asp:TextBox>
                                <%-- <button type="button" class="toggle-password" 
                                    style="position: absolute; right: 1rem; top: 50%; transform: translateY(-50%); background: none; border: none; color: var(--gray-500); cursor: pointer;"
                                    aria-label="Toggle password visibility">
                                <i class="far fa-eye"></i>
                            </button>--%>
                            </div>
                        </div>

                        <%--<div class="form-group" style="display: flex; align-items: center; margin: 1.5rem 0;">
                        <input type="checkbox" id="remember" name="remember" 
                               style="width: 1rem; height: 1rem; margin: 0 0.5rem 0 0; accent-color: var(--primary-500);">
                        <label for="remember" style="font-size: 0.9375rem; color: var(--gray-700); cursor: pointer;">
                            Remember me
                        </label>
                    </div--%>

                        <%--<button type="submit" class="btn btn-primary btn-block">Sign In</button>--%>
                        <asp:Button ID="btnsignin" class="btn btn-primary btn-block" runat="server" Text="Button" OnClick="btnsignin_Click" />

                        <div style="margin-top: 2rem; text-align: center;">
                            <p style="color: var(--gray-600); font-size: 0.9375rem; margin: 0;">
                                Don't have an admin account? 
                            <a href="Register.aspx" style="color: var(--primary-600); text-decoration: none; font-weight: 500;">Contact administrator
                            </a>
                            </p>
                            <a href="../index.aspx">Back to site</a>
                        </div>
                    </form>
                </div>

                <div class="auth-footer">
                    <p>&copy; 2025 Rajkot Marketing Yard. All rights reserved.</p>
                </div>
            </div>
        </div>

        <style>
            .form-control:focus {
                border-color: var(--primary-500);
                box-shadow: 0 0 0 3px rgba(34, 197, 94, 0.2);
                outline: none;
            }

            .form-control {
                width: 100%;
                padding: 0.75rem 1rem;
                border: 1px solid var(--gray-300);
                border-radius: 0.375rem;
                font-size: 1rem;
                transition: border-color 0.2s, box-shadow 0.2s;
            }

            .btn-primary {
                background: var(--primary-600);
                color: white;
                border: none;
                padding: 0.75rem 1.5rem;
                border-radius: 0.375rem;
                font-weight: 500;
                font-size: 1rem;
                width: 100%;
                cursor: pointer;
                transition: background-color 0.2s;
            }

                .btn-primary:hover {
                    background: var(--primary-700);
                }

            .form-group {
                margin-bottom: 1.5rem;
            }

                .form-group label {
                    display: block;
                    margin-bottom: 0.5rem;
                    font-weight: 500;
                    color: var(--gray-700);
                    font-size: 0.9375rem;
                }
        </style>

        <script>
            // Toggle password visibility
            document.querySelector('.toggle-password').addEventListener('click', function () {
                const passwordInput = document.getElementById('password');
                const icon = this.querySelector('i');

                if (passwordInput.type === 'password') {
                    passwordInput.type = 'text';
                    icon.classList.remove('fa-eye');
                    icon.classList.add('fa-eye-slash');
                } else {
                    passwordInput.type = 'password';
                    icon.classList.remove('fa-eye-slash');
                    icon.classList.add('fa-eye');
                }
            });

            // Handle form submission
            document.getElementById('loginForm').addEventListener('submit', function (e) {
                e.preventDefault();
                // In a real app, you would validate and submit the form here
                // For demo, we'll just redirect to the dashboard
                window.location.href = 'index.html';
            });
        </script>
    </body>
    </html>

</asp:Content>

