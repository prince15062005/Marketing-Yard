<%@ Page Title="" Language="C#" MasterPageFile="~/Buyer/buyerdashboard.Master" AutoEventWireup="true" CodeBehind="viewDetails.aspx.cs" Inherits="Marketing_Yard.Buyer.viewDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder3" runat="server">
</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <center>
        <main style="padding-top: 250px;">
            <asp:DataList ID="DataList1" runat="server" RepeatDirection="Horizontal" CellPadding="3" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" GridLines="Both">
                <FooterStyle BackColor="White" ForeColor="#000066" />
                <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                <ItemStyle ForeColor="#000066" />
                <ItemTemplate>
                    Crop Type:
         <asp:Label ID="Label1" runat="server" Text='<%# Eval("CropType") %>'></asp:Label>
                    <br>
                    <br>
                    Variety:
         <asp:Label ID="Label2" runat="server" Text='<%# Eval("Variety") %>'></asp:Label>
                    <br>
                    <br>
                    Price Pr KG:
         <asp:Label ID="Label3" runat="server" Text='<%# Eval("Priceperkg") %>'></asp:Label>
                    <br>
                    <br>
                    Description:
            <asp:Label ID="Label4" runat="server" Text='<%# Eval("Description") %>'></asp:Label>
                </ItemTemplate>
                <SelectedItemStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
            </asp:DataList>
        </main>
    </center>
</asp:Content>

