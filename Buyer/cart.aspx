<%@ Page Title="" Language="C#" MasterPageFile="~/Buyer/buyerdashboard.Master" AutoEventWireup="true" CodeBehind="cart.aspx.cs" Inherits="Marketing_Yard.Buyer.cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <main>
        <!-- Dashboard Header -->
        <section class="dashboard-header">
            <div class="container">
                <h1><i class="fas fa-tachometer-alt"></i>Buyer Dashboard</h1>
                <p>
                    Discover quality crops, track market trends, and connect directly with farmers for the best deals
                </p>
            </div>
        </section>

        <!-- Dashboard Navigation -->
        <section class="dashboard-nav">
            <div class="container">
                <ul>
                    <li><a href="cart.aspx" class="dashboard-tab" data-tab="my-interests"><i class="fas fa-heart"></i>Cart List </a></li>
                </ul>
            </div>
        </section>
        <asp:GridView runat="server" ID="gvCart" AutoGenerateColumns="False" DataKeyNames="Crop_cart_Id" OnRowCommand="gvCart_RowCommand1" >
            <Columns>

                <asp:TemplateField HeaderText="Crop Type">
                    <ItemTemplate>
                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("CropType") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Product Price">
                    <ItemTemplate>
                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("Crop_Price") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Product Quantity">
                    <ItemTemplate>
                        <asp:Label ID="Label3" runat="server" Text='<%# Eval("Crop_Quantity") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Quantity">
                    <ItemTemplate>
                        <asp:TextBox ID="txtQuantity" runat="server" Text='<%# Eval("Crop_Quantity") %>'></asp:TextBox>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:LinkButton ID="btnRemove" runat="server" CommandName="Remove" CommandArgument='<%# Eval("Crop_cart_Id") %>'>Remove</asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <asp:Button ID="txtUpdateCart" runat="server" Text="update cart" OnClick="txtUpdateCart_Click2" />
        <br />
        <asp:Label ID="lblFinalTotal" runat="server" Text="lblFinalTotal"></asp:Label>
    </main>
</asp:Content>

