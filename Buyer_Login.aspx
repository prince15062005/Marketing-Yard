<%@ Page Title="" Language="C#" MasterPageFile="~/Buyer_Login.Master" AutoEventWireup="true" CodeBehind="Buyer_Login.aspx.cs" Inherits="Marketing_Yard.Buyer_Login1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <main>
    <section class="hero" style="min-height: auto; padding: 40px 0;">
        <div class="container">
            <div class="form-container">
                <h2 class="text-center mb-3"><i class="fas fa-sign-in-alt"></i>Buyer Login </h2>
                <p class="text-center mb-3">
                    Access your buyer dashboard</p>
                <form id="buyer-login-form">
                    <div class="form-group">
                        <label for="email">
                        Email Address *</label>
                        <%--<input type="email" id="email" name="email" class="form-control" required>--%>
                        <asp:TextBox ID="email" class="form-control" runat="server"></asp:TextBox>
                        <div id="email-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="password">
                        Password *</label>
                        <div style="position: relative;">
                            <%--<input type="password" id="password" name="password" class="form-control" required>--%>
                            <asp:TextBox ID="password" class="form-control" runat="server" TextMode="Password"></asp:TextBox>
                            <button type="button" id="toggle-password" style="position: absolute; right: 10px; top: 50%; transform: translateY(-50%); background: none; border: none; cursor: pointer;">
                                <i class="fas fa-eye"></i>
                            </button>
                        </div>
                        <div id="password-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <%--<div class="form-group">
                        <label>
                        <input type="checkbox" id="remember-me" name="rememberMe"> Remember me
                        </label>
                        &nbsp;</div>
                    <div id="login-message" class="error-message" style="display: none;">
                    </div>--%>
                    <%--<button type="submit" class="btn btn-primary w-100">
                        <i class="fas fa-sign-in-alt"></i>Login
                    </button>--%>
                    <asp:Button ID="btnsubmit" class="btn btn-primary w-100" runat="server" Text="Login" OnClick="btnsubmit_Click" />
                </form>
                <div class="text-center mt-3">
                    <p>
                        Don't have an account? <a href="Buyer_reg.aspx" style="color: #4a7c59;">Register here</a></p>
                    <p>
                        <a href="#" style="color: #6c757d;">Forgot Password?</a></p>
                </div>
            </div>
        </div>
    </section>
    </main>
</asp:Content>

