<%@ Page Title="" Language="C#" MasterPageFile="~/buyer_reg.Master" AutoEventWireup="true" CodeBehind="Buyer_reg.aspx.cs" Inherits="Marketing_Yard.Buyer_reg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <main>
    <section class="hero" style="min-height: auto; padding: 40px 0;">
        <div class="container">
            <div class="form-container">
                <h2 class="text-center mb-3"><i class="fas fa-user-plus"></i>Buyer Registration </h2>
                <p class="text-center mb-3">
                    Join our platform to buy fresh crops directly from farmers</p>
                <form id="buyer-registration-form">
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
                        <asp:TextBox ID="phone" class="form-control" placeholder="10-digit mobile number" runat="server"></asp:TextBox>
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
                        <label for="business-name">
                        Business/Company Name *</label>
                        <%--<input type="text" id="business-name"  name="businessName" class="form-control" required>--%>
                        <asp:TextBox ID="businessname" class="form-control" runat="server"></asp:TextBox>
                        <div id="business-name-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="business-type">
                        Business Type *</label>
                        <asp:DropDownList ID="businesstype" runat="server">
                            <asp:ListItem>Select Business Type</asp:ListItem>
                            <asp:ListItem>Retailer</asp:ListItem>
                            <asp:ListItem>Wholesaler</asp:ListItem>
                            <asp:ListItem></asp:ListItem>
                            <asp:ListItem>Food Processor</asp:ListItem>
                            <asp:ListItem>Exporter</asp:ListItem>
                            <asp:ListItem>Restaurant/Hotel</asp:ListItem>
                            <asp:ListItem>Individual Buyer</asp:ListItem>
                            <asp:ListItem>Other</asp:ListItem>
                        </asp:DropDownList>
                        <%--<select id="business-type" name="businessType" class="form-control" required>
                            <option value="">Select Business Type</option>
                            <option value="Retailer">Retailer</option>
                            <option value="Wholesaler">Wholesaler</option>
                            <option value="Processor">Food Processor</option>
                            <option value="Exporter">Exporter</option>
                            <option value="Restaurant">Restaurant/Hotel</option>
                            <option value="Individual">Individual Buyer</option>
                            <option value="Other">Other</option>
                        </select>--%>
                        <div id="business-type-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="address">
                        Business Address *</label>
                        <%--<textarea id="address" name="address" class="form-control" rows="3" required></textarea>--%>
                        <asp:TextBox ID="address" class="form-control" rows="3" runat="server"></asp:TextBox>
                        <div id="address-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="city">
                        City *</label>
                        <%--<input type="text" id="city" name="city" class="form-control" required>--%>
                        <asp:TextBox ID="city" class="form-control" runat="server"></asp:TextBox>
                        <div id="city-error" class="error-message" style="display: none;">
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
                            <asp:ListItem>Select District</asp:ListItem>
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
                        <label for="pincode">
                        Pincode *</label>
                        <%--<input type="text" id="pincode" name="pincode" class="form-control" pattern="[0-9]{6}" maxlength="6" required>--%>
                        <asp:TextBox ID="pincode" class="form-control" pattern="[0-9]{6}" maxlength="6" runat="server"></asp:TextBox>
                        <div id="pincode-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="gst-number">
                        GST Number</label>
                        <%--<input type="text" id="gst-number" name="gstNumber" class="form-control" placeholder="Optional - for business buyers">--%>
                        <asp:TextBox ID="gstnumber" class="form-control" placeholder="Optional - for business buyers" runat="server"></asp:TextBox>
                        <div id="gst-number-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="interested-crops">
                        Interested Crop Types *</label>
                        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 0.5rem; margin-top: 0.5rem;">
                           <%-- <label>
                            <input type="checkbox" name="interestedCrops" value="Wheat"> Wheat</label>
                            <label>
                            <input type="checkbox" name="interestedCrops" value="Rice"> Rice</label>
                            <label>
                            <input type="checkbox" name="interestedCrops" value="Cotton"> Cotton</label>
                            <label>
                            <input type="checkbox" name="interestedCrops" value="Groundnut"> Groundnut</label>
                            <label>
                            <input type="checkbox" name="interestedCrops" value="Sugarcane"> Sugarcane</label>
                            <label>
                            <input type="checkbox" name="interestedCrops" value="Onion"> Onion</label>
                            <label>
                            <input type="checkbox" name="interestedCrops" value="Potato"> Potato</label>
                            <label>
                            <input type="checkbox" name="interestedCrops" value="Tomato"> Tomato</label>
                            <label>
                            <input type="checkbox" name="interestedCrops" value="Chili"> Chili</label>
                            <label>
                            <input type="checkbox" name="interestedCrops" value="Turmeric"> Turmeric</label>--%>
                            <asp:CheckBoxList ID="CheckBoxList1" runat="server" CellPadding="1" CellSpacing="1" OnSelectedIndexChanged="CheckBoxList1_SelectedIndexChanged">
                                <asp:ListItem>Wheat</asp:ListItem>
                                <asp:ListItem>Rice</asp:ListItem>
                                <asp:ListItem>Cotton</asp:ListItem>
                                <asp:ListItem>Groundnut</asp:ListItem>
                                <asp:ListItem>Sugarcane</asp:ListItem>
                                <asp:ListItem>Onion</asp:ListItem>
                                <asp:ListItem>Potato</asp:ListItem>
                                <asp:ListItem>Tomato</asp:ListItem>
                                <asp:ListItem>Chili</asp:ListItem>
                                <asp:ListItem>Turmeric</asp:ListItem>
                            </asp:CheckBoxList>
                        </div>
                        <div id="interested-crops-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="monthly-requirement">
                        Estimated Monthly Requirement (in Quintals)</label>
                        <%--<input type="number" id="monthly-requirement" name="monthlyRequirement" class="form-control" min="1" step="0.1">--%>
                        <asp:TextBox ID="monthlyrequirement"  class="form-control" min="1" step="0.1" runat="server"></asp:TextBox>
                        <div id="monthly-requirement-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="bank-account">
                        Bank Account Number</label>
                        <%--<input type="text" id="bank-account" name="bankAccount" class="form-control" placeholder="For payment purposes">--%>
                        <asp:TextBox ID="bankaccount" class="form-control" placeholder="For payment purposes" runat="server"></asp:TextBox>
                        <div id="bank-account-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="ifsc-code">
                        IFSC Code</label>
                        <%--<input type="text" id="ifsc-code" name="ifscCode" class="form-control" placeholder="Bank IFSC Code">--%>
                        <asp:TextBox ID="ifccode" class="form-control" placeholder="Bank IFSC Code" runat="server"></asp:TextBox>
                        <div id="ifsc-code-error" class="error-message" style="display: none;">
                        </div>
                    </div>
                    <%--<div class="form-group">
                        <label>
                        <input type="checkbox" id="terms" name="terms" required> I agree to the <a href="#" style="color: #4a7c59;">Terms and Conditions</a> *
                        </label>
                        &nbsp;<div id="terms-error" class="error-message" style="display: none;">
                        </div>
                    </div>--%>
                    <div id="registration-message" class="error-message" style="display: none;">
                    </div>
                    <%--<button type="submit" class="btn btn-primary w-100">
                        <i class="fas fa-user-plus"></i>Register as Buyer
                    </button>--%>
                    <asp:Button ID="btnreg" class="btn btn-primary w-100" runat="server" Text="Register as Buyer" OnClick="btnreg_Click" />
                </form>
                <div class="text-center mt-3">
                    <p>
                        Already have an account? <a href="buyer-login.html" style="color: #4a7c59;">Login here</a></p>
                </div>
            </div>
        </div>
    </section>
    </main>
</asp:Content>




