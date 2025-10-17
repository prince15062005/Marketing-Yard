<%@ Page Title="" Language="C#" MasterPageFile="~/Farmer/farmer_reg.Master" AutoEventWireup="true" CodeBehind="farmerregistration.aspx.cs" Inherits="Marketing_Yard.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <main>
    <section class="hero" style="min-height: auto; padding: 40px 0;">
        <div class="container">
            <div class="form-container">
                <h2 class="text-center mb-3"><i class="fas fa-user-plus"></i>Farmer Registration </h2>
                <p class="text-center mb-3">
                    Join our platform to sell your crops directly to buyers</p>
                <form id="farmer-registration-form">
                    <div class="form-group">
                        <label for="name">
                        Full Name *</label>
                        <%--<input type="text" id="name" name="name" class="form-control" required>--%>
                        <asp:TextBox ID="name" class="form-control" runat="server"></asp:TextBox>
                        <div id="name-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="email">
                        Email Address *</label>
                        <%--<input type="email" id="email" name="email" class="form-control" required>--%>
                        <asp:TextBox ID="email" class="form-control" runat="server"></asp:TextBox>
                        <div id="email-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="phone">
                        Phone Number *</label>
                        <%--<input type="tel" id="phone" name="phone" class="form-control" placeholder="10-digit mobile number" required>--%>
                        <asp:TextBox ID="phone" class="form-control" runat="server"></asp:TextBox>
                        <div id="phone-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="password">
                        Password *</label>
                        <%--<input type="password" id="password" name="password" class="form-control" minlength="6" required>--%>
                        <asp:TextBox ID="password" class="form-control" runat="server" TextMode="Password"></asp:TextBox>
                        <div id="password-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="confirm-password">
                        Confirm Password *</label>
                        <%--<input type="password" id="confirm-password" name="confirmPassword" class="form-control" required>--%>
                        <asp:TextBox ID="confirmpassword" class="form-control" runat="server" TextMode="Password"></asp:TextBox>
                        <div id="confirm-password-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="address">
                        Farm Address *</label>
                        <%--<textarea id="address" name="address" class="form-control" rows="3" required></textarea>--%>
                        <asp:TextBox ID="address" class="form-control" runat="server"></asp:TextBox>
                        <div id="address-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="village">
                        Village/City *</label>
                        <%--<input type="text" id="village" name="village" class="form-control" required>--%>
                        <asp:TextBox ID="village" class="form-control"  runat="server"></asp:TextBox>
                        <div id="village-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="district">
                        District *</label>
                        <%--<select id="district" name="district" class="form-control" required>
                            <option value="">Select District</option>
                            <option value="Rajkot">Rajkot</option>
                            <option value="Ahmedabad">Ahmedabad</option>
                            <option value="Surat">Surat</option>
                            <option value="Vadodara">Vadodara</option>
                            <option value="Jamnagar">Jamnagar</option>
                            <option value="Junagadh">Junagadh</option>
                            <option value="Bhavnagar">Bhavnagar</option>
                            <option value="Gandhinagar">Gandhinagar</option>
                            <option value="Anand">Anand</option>
                            <option value="Mehsana">Mehsana</option>
                        </select>--%>
                        <asp:DropDownList ID="district" class="form-control" runat="server">
                            <asp:ListItem>Select Distric</asp:ListItem>
                            <asp:ListItem>Rajkot</asp:ListItem>
                            <asp:ListItem>Ahmedabad</asp:ListItem>
                            <asp:ListItem>Surat</asp:ListItem>
                            <asp:ListItem>Vadodara</asp:ListItem>
                            <asp:ListItem>Jamnagar</asp:ListItem>
                            <asp:ListItem>Junagadh</asp:ListItem>
                            <asp:ListItem>Bhavnagar</asp:ListItem>
                            <asp:ListItem>Gandhinagar</asp:ListItem>
                            <asp:ListItem>Anand</asp:ListItem>
                            <asp:ListItem>Mehsana</asp:ListItem>
                        </asp:DropDownList>

                        <div id="district-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="farm-size">
                        Farm Size (in acres) *</label>
                        <%--<input type="number" id="farm-size" name="farmSize" class="form-control" min="0.1" step="0.1" required>--%>
                        <asp:TextBox ID="farmsize" class="form-control" runat="server"></asp:TextBox>
                        <div id="farm-size-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="crops-grown">
                        Primary Crops Grown *</label>
                        <%--<input type="text" id="crops-grown" name="cropsGrown" class="form-control" placeholder="e.g., Wheat, Cotton, Groundnut" required>--%>
                        <asp:TextBox ID="cropsgrown" class="form-control" runat="server"></asp:TextBox>
                        <div id="crops-grown-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="experience">
                        Farming Experience (years) *</label>
                        <%--<input type="number" id="experience" name="experience" class="form-control" min="0" max="100" required>--%>
                        <asp:TextBox ID="experience" class="form-control" runat="server"></asp:TextBox>
                        <div id="experience-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="bank-account">
                        Bank Account Number</label>
                        <%--<input type="text" id="bank-account" name="bankAccount" class="form-control" placeholder="For payment purposes">--%>
                        <asp:TextBox ID="bankaccount" class="form-control" runat="server"></asp:TextBox>
                        <div id="bank-account-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="ifsc-code">
                        IFSC Code</label>
                        <%--<input type="text" id="ifsc-code" name="ifscCode" class="form-control" placeholder="Bank IFSC Code">--%>
                        <asp:TextBox ID="ifsccode" class="form-control" runat="server"></asp:TextBox>
                        <div id="ifsc-code-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <%--<label>
                        <input type="checkbox" id="terms" name="terms" required> I agree to the <a href="#" style="color: #4a7c59;">Terms and Conditions</a> *

                        </label>--%>
                        &nbsp;<div id="terms-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div id="registration-message" class="error-message" style="display: none;">
                    </div>
                    <%--<button type="submit" class="btn btn-primary w-100">
                        <i class="fas fa-user-plus"></i>Register as Farmer
                    </button>--%>
                    <asp:Button ID="btnsub" class="btn btn-primary w-100" runat="server" Text="Register as Farmer" OnClick="btnsub_Click" />
                </form>
                <div class="text-center mt-3">
                    <p>
                        Already have an account? <a href="farmer-login.html" style="color: #4a7c59;">Login here</a></p>
                </div>
            </div>
        </div>
    </section>
    </main>
</asp:Content>




