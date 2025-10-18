<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="UserRegister.aspx.cs" Inherits="EcommerceProject.UserRegister" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style1 {
        width: 221px;
    }
    .auto-style2 {
        width: 324px;
    }
    .auto-style3 {
        width: 221px;
        height: 38px;
    }
    .auto-style4 {
        width: 324px;
        height: 38px;
    }
    .auto-style5 {
        height: 38px;
    }
    .auto-style6 {
        width: 178px;
    }
    .auto-style7 {
        width: 178px;
        height: 38px;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">
            <asp:Label ID="lblregister" runat="server" Text="Label" Visible="False"></asp:Label>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label5" runat="server" Text="Name"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtname" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtname" ErrorMessage="Enter Name"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label6" runat="server" Text="Age"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtage" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="txtage" ErrorMessage="Age must be between 15 and 80" MaximumValue="80" MinimumValue="15"></asp:RangeValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label7" runat="server" Text="Email"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtemail" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtemail" ErrorMessage="Invalid Email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style7">&nbsp;</td>
        <td class="auto-style3">
            <asp:Label ID="Label8" runat="server" Text="Phone"></asp:Label>
        </td>
        <td class="auto-style4">
            <asp:TextBox ID="txtphone" runat="server"></asp:TextBox>
        </td>
        <td class="auto-style5">
            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtphone" ErrorMessage="Invalid Phone Number" ValidationExpression="^[6789]\d{9}$"></asp:RegularExpressionValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label9" runat="server" Text="Address"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtaddress" ErrorMessage="Enter Address"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label10" runat="server" Text="Location"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtlocation" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtlocation" ErrorMessage="Enter Location"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label11" runat="server" Text="Pincode"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtpincode" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txtpincode" ErrorMessage="Invalid Pincode" ValidationExpression="^[1-9][0-9]{5}$"></asp:RegularExpressionValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label12" runat="server" Text="State"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:DropDownList ID="dropstate" runat="server" AutoPostBack="True" OnSelectedIndexChanged="dropstate_SelectedIndexChanged">
            </asp:DropDownList>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="dropstate" ErrorMessage="Select State"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label13" runat="server" Text="District"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:DropDownList ID="dropdistrict" runat="server">
            </asp:DropDownList>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label14" runat="server" Text="Username"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtusername" runat="server" AutoPostBack="True" OnTextChanged="txtusername_TextChanged"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtusername" ErrorMessage="Enter Username"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label15" runat="server" Text="Password"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtpassword" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">
            <asp:Label ID="Label16" runat="server" Text="Retype Password"></asp:Label>
        </td>
        <td class="auto-style2">
            <asp:TextBox ID="txtconpassword" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtpassword" ControlToValidate="txtconpassword" ErrorMessage="Passwords do not match"></asp:CompareValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">
            <asp:Button ID="btnregister" runat="server" OnClick="btnregister_Click" Text="Register" />
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style7">&nbsp;</td>
        <td class="auto-style3"></td>
        <td class="auto-style4"></td>
        <td class="auto-style5"></td>
    </tr>
    <tr>
        <td class="auto-style6">&nbsp;</td>
        <td class="auto-style1">&nbsp;</td>
        <td class="auto-style2">&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
</table>
</asp:Content>
