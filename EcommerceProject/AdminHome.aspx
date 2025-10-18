<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="EcommerceProject.AdminHome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style1 {
        width: 219px;
    }
    .auto-style2 {
        width: 340px;
    }
    .auto-style3 {
        width: 77px;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
    <tr>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style3">&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">
            <asp:ImageButton ID="btnAddCategory" runat="server" BackColor="#CCCCCC" BorderColor="#CCCCCC" BorderStyle="Outset" Height="238px" PostBackUrl="~/AddCategory.aspx" Width="335px" />
        </td>
        <td class="auto-style3">&nbsp;</td>
        <td>
            <asp:ImageButton ID="btnAddProduct" runat="server" BackColor="#CCCCCC" BorderColor="#CCCCCC" BorderStyle="Outset" Height="238px" PostBackUrl="~/AddProduct.aspx" Width="335px" />
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style3">&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">
            <asp:ImageButton ID="btnEditCategory" runat="server" BackColor="#CCCCCC" BorderColor="#CCCCCC" BorderStyle="Outset" Height="238px" PostBackUrl="~/EditCategory.aspx" Width="335px" />
        </td>
        <td class="auto-style3">&nbsp;</td>
        <td>
            <asp:ImageButton ID="btnEditProduct" runat="server" BackColor="#CCCCCC" BorderColor="#CCCCCC" BorderStyle="Outset" Height="238px" PostBackUrl="~/EditProduct.aspx" Width="335px" />
        </td>
        <td>&nbsp;</td>
    </tr>
</table>
</asp:Content>
