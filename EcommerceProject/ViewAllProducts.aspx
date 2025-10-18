<%@ Page Title="" Language="C#" MasterPageFile="~/Site3.Master" AutoEventWireup="true" CodeBehind="ViewAllProducts.aspx.cs" Inherits="EcommerceProject.Products" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 41px;
        }
        .auto-style2 {
            width: 18px;
        }
        .auto-style3 {
            width: 18px;
            height: 38px;
        }
        .auto-style4 {
            height: 38px;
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
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>
                <asp:Label ID="lblcategoryname" runat="server" Text="Label" Font-Bold="True" Font-Size="X-Large"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>
                <asp:DataList ID="DataList1" runat="server" RepeatColumns="5">
                    <ItemTemplate>
                            <div style="border:1px solid #ccc; padding:10px; margin:5px; border-radius:6px;">
                                <table class="w-100">
                                    <tr>
                                        <td class="auto-style2" >&nbsp;</td>
                                        <td style="text-align:center;">
                                            &nbsp;</td>
                                        <td>&nbsp;</td>
                                        <td>&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td class="auto-style2">&nbsp;</td>
                                        <td style="text-align:center;">
                                            <asp:ImageButton ID="ImageButton1" runat="server" CommandArgument='<%# Eval("Product_ID") %>' Height="150px" ImageUrl='<%# Eval("ProductImage") %>' Width="181px" OnCommand="ImageButton1_Command" />
                                        </td>
                                        <td>&nbsp;</td>
                                        <td>&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td class="auto-style3">&nbsp;</td>
                                        <td class="auto-style4" style="text-align:center;">
                                            <asp:Label ID="Label3" runat="server" Font-Bold="True" Text='<%# Eval("ProductName") %>'></asp:Label>
                                        </td>
                                        <td class="auto-style4">&nbsp;</td>
                                        <td class="auto-style4">&nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td class="auto-style3"></td>
                                        <td class="auto-style4" style="text-align:center;">
                                            <asp:Label ID="Label1" runat="server" Font-Bold="True" Text='<%# "₹" + String.Format("{0:N2}", Eval("ProductPrice")) %>'></asp:Label>
                                        </td>
                                        <td class="auto-style4"></td>
                                        <td class="auto-style4"></td>
                                    </tr>
                                    <tr>
                                        <td class="auto-style3"></td>
                                        <td style="text-align:center;" class="auto-style4">
                                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("ProductDescription") %>'></asp:Label>
                                        </td>
                                        <td class="auto-style4"></td>
                                        <td class="auto-style4"></td>
                                    </tr>
                                    <tr>
                                        <td class="auto-style2">&nbsp;</td>
                                        <td>&nbsp;</td>
                                        <td>&nbsp;</td>
                                        <td>&nbsp;</td>
                                    </tr>
                                </table>
                            </div>
                    </ItemTemplate>
                </asp:DataList>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>
