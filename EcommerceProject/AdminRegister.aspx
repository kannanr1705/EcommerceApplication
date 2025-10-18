<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="AdminRegister.aspx.cs" Inherits="EcommerceProject.AdminRegister" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style1 {
        width: 231px;
    }
    .auto-style2 {
        width: 294px;
    }
    .auto-style3 {
        width: 231px;
        height: 38px;
    }
    .auto-style4 {
        width: 294px;
        height: 38px;
    }
    .auto-style5 {
        height: 38px;
    }
    .auto-style6 {
        width: 231px;
        height: 43px;
    }
    .auto-style7 {
        width: 294px;
        height: 43px;
    }
    .auto-style8 {
        height: 43px;
    }
    .auto-style9 {
        width: 445px;
    }
    .auto-style10 {
        height: 38px;
        width: 445px;
    }
    .auto-style11 {
        height: 43px;
        width: 445px;
    }
    .auto-style12 {
        width: 178px;
    }
    .auto-style13 {
        width: 178px;
        height: 38px;
    }
    .auto-style14 {
        width: 178px;
        height: 43px;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
    <tr>
        <td class="auto-style12">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style9">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style12">
            &nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label1" runat="server" Text="Name"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtname" runat="server"></asp:TextBox>
        </td>
        <td class="auto-style9">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtname" ErrorMessage="Enter the Name"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style12">
            &nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label2" runat="server" Text="Email"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtemail" runat="server"></asp:TextBox>
        </td>
        <td class="auto-style9">
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtemail" ErrorMessage="Invalid Email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style13">
        </td>
        <td class="auto-style3">
            <asp:Label ID="Label3" runat="server" Text="Phone"></asp:Label>
        </td>
        <td class="auto-style4">
            <asp:TextBox ID="txtphone" runat="server"></asp:TextBox>
        </td>
        <td class="auto-style10">
            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtphone" ErrorMessage="Invalid Phone Number" ValidationExpression="^[6789]\d{9}$"></asp:RegularExpressionValidator>
        </td>
        <td class="auto-style5"></td>
    </tr>
    <tr>
        <td class="auto-style12">
            &nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label4" runat="server" Text="UserName"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtusername" runat="server" AutoPostBack="True" OnTextChanged="txtusername_TextChanged"></asp:TextBox>
        </td>
        <td class="auto-style9">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtusername" ErrorMessage="Enter Username"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style12">
            &nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label5" runat="server" Text="Password"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtpassword" runat="server" TextMode="Password"></asp:TextBox>
        </td>
        <td class="auto-style9">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style12">
            &nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label6" runat="server" Text="Retype Password"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtconfirmpassword" runat="server" TextMode="Password"></asp:TextBox>
        </td>
        <td class="auto-style9">
            <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtpassword" ControlToValidate="txtconfirmpassword" ErrorMessage="Passwords do not match"></asp:CompareValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style12">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style9">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style14">&nbsp;</td>
        <td class="auto-style6"></td>
        <td class="auto-style7">
            <asp:Button ID="btnregister" runat="server" OnClick="btnregister_Click" Text="Register" />
        </td>
        <td class="auto-style11"></td>
        <td class="auto-style8"></td>
    </tr>
    <tr>
        <td class="auto-style12">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style9">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style12">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">
            <asp:Label ID="lblregister" runat="server" Text="Label" Visible="False"></asp:Label>
        </td>
        <td class="auto-style9">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style12">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style9">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style12">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style9">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style12">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style9">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style12">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style9">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
</table>
</asp:Content>
