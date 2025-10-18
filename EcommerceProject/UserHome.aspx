<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UserHome.aspx.cs" Inherits="EcommerceProject.UserHome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 48px;
        }
        .auto-style2 {
            width: 241px;
        }
        .auto-style4 {
            width: 32px;
            height: 38px;
        }
        .auto-style5 {
            width: 241px;
            height: 38px;
        }
        .auto-style6 {
            height: 38px;
        }
        .auto-style7 {
            width: 32px;
        }
        .auto-style8 {
            margin-left: 0px;
        }
        .description {
            text-align: center;
            white-space: normal; 
            word-wrap: break-word; 
        }
        div::-webkit-scrollbar {
            display: none; 
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>
                <div style="overflow-x:scroll; white-space:nowrap; width:100%; scrollbar-width:none; -ms-overflow-style:none;">
                    <asp:DataList ID="DataList1" runat="server" CssClass="auto-style8" RepeatDirection="Horizontal">
                        <ItemTemplate>
                          <div style="display:inline-block; width:220px; text-align:center; margin:10px;">
                            <table class="w-100">
                                <tr>
                                    <td class="auto-style7">&nbsp;</td>
                                    <td class="auto-style2" style="text-align:center;">
                                        <asp:ImageButton ID="imgCategory" runat="server" CommandArgument='<%# Eval("Category_ID") %>'   Height="136px" ImageUrl='<%# Eval("CategoryImage") %>' Width="195px" OnCommand="imgCategory_Command" />
                                    </td>
                                    <td>&nbsp;</td>
                                </tr>
                                <tr>
                                    <td class="auto-style4"></td>
                                    <td class="auto-style5"style="text-align:center;">
                                        <asp:Label ID="lblname" runat="server" Font-Bold="True" Text='<%# Eval("CategoryName") %>'></asp:Label>
                                    </td>
                                    <td class="auto-style6"></td>
                                </tr>
                                <tr>
                                    <td class="auto-style4"></td>
                                    <td class="auto-style5" style="text-align:center;">
                                        <asp:Label ID="lbldescription" runat="server" CssClass="description" Text='<%# Eval("CategoryDescription") %>'></asp:Label>
                                    </td>
                                    <td class="auto-style6"></td>
                                </tr>
                                <tr>
                                    <td class="auto-style7">&nbsp;</td>
                                    <td class="auto-style2">&nbsp;</td>
                                    <td>&nbsp;</td>
                                </tr>
                            </table>
                          </div>
                        </ItemTemplate>
                    </asp:DataList>
                </div>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
