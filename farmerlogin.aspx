<%@ Page Title="" Language="C#" MasterPageFile="~/farmerlogin.Master" AutoEventWireup="true" CodeBehind="farmerlogin.aspx.cs" Inherits="Marketing_Yard.farmerlogin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <main>
    <section class="hero" style="min-height: auto; padding: 40px 0;">
        <div class="container">
            <div class="form-container">
                <h2 class="text-center mb-3"><i class="fas fa-sign-in-alt"></i>Farmer Login </h2>
                <p class="text-center mb-3">
                    Access your farmer dashboard</p>
                <form id="farmer-login-form">
                    <div class="form-group">
                        <label for="email">
                        Email Address *</label>
                        <%--<input type="email" id="email" name="email" class="form-control" required>--%>
                        <asp:TextBox ID="email" class="form-control" runat="server"></asp:TextBox>
                        <div id="email-error" class="form-control" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="password">
                        Password *</label>
                        <div style="position: relative;">
                            <%--<input type="password" id="password" name="password" class="form-control" required>--%>
                            <asp:TextBox ID="password" class="form-control" runat="server" TextMode="Password"></asp:TextBox>
                            
                        </div>
                        <div id="password-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label>
                        <input type="checkbox" id="remember-me" name="rememberMe"> Remember me
                        </label>
                        &nbsp;</div>
                    <div id="login-message" class="error-message" style="display: none;">
                    </div>
                   <%-- <button type="submit" class="btn btn-primary w-100">
                        <i class="fas fa-sign-in-alt"></i>Login
                    </button>--%>
                    <asp:Button ID="FrmLogin" runat="server" Text="Farmer Login" class="btn btn-primary w-100" OnClick="FrmLogin_Click" />
                </form>
                <div class="text-center mt-3">
                    <p>
                        Don't have an account? <a href="farmer-registration.html" style="color: #4a7c59;">Register here</a></p>
                    <p>
                        <a href="#" style="color: #6c757d;">Forgot Password?</a></p>
                </div>
            </div>
        </div>
    </section>
    </main>
</asp:Content>


