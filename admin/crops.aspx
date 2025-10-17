<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Index.Master" AutoEventWireup="true" CodeBehind="crops.aspx.cs" Inherits="Marketing_Yard.admin.crops" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <main class="admin-main">
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" Width="1211px" >
     <Columns>
         <asp:TemplateField HeaderText="Crop Type">
             <ItemTemplate>
                 <asp:Label ID="Label1" runat="server" Text='<%# Eval("Croptype") %>'></asp:Label>
             </ItemTemplate>
         </asp:TemplateField>
         <asp:TemplateField HeaderText="Variety">
             <ItemTemplate>
                 <asp:Label ID="Label2" runat="server" Text='<%# Eval("Variety") %>'></asp:Label>
             </ItemTemplate>
         </asp:TemplateField>
         <asp:TemplateField HeaderText="Quabtity">
             <ItemTemplate>
                 <asp:Label ID="Label3" runat="server" Text='<%# Eval("Quantity") %>'></asp:Label>
             </ItemTemplate>
         </asp:TemplateField>
         <asp:TemplateField HeaderText="Price Per Kg">
             <ItemTemplate>
                 <asp:Label ID="Label4" runat="server" Text='<%# Eval("Priceperkg") %>'></asp:Label>
             </ItemTemplate>
         </asp:TemplateField>
         <asp:TemplateField HeaderText="Harvest Date">
             <ItemTemplate>
                 <asp:Label ID="Label5" runat="server" Text='<%# Eval("Harvestdate") %>'></asp:Label>
             </ItemTemplate>
         </asp:TemplateField>
         <asp:TemplateField HeaderText="Location">
             <ItemTemplate>
                 <asp:Label ID="Label6" runat="server" Text='<%# Eval("Location") %>'></asp:Label>
             </ItemTemplate>
         </asp:TemplateField>
         <asp:TemplateField HeaderText="Description">
             <ItemTemplate>
                 <asp:Label ID="Label7" runat="server" Text='<%# Eval("Description") %>'></asp:Label>
             </ItemTemplate>
         </asp:TemplateField>
         </Columns>
 </asp:GridView>
    </main>
 

</asp:Content>

