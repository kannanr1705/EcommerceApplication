<%@ Page Title="" Language="C#" MasterPageFile="~/Site3.Master" AutoEventWireup="true" CodeBehind="ViewOneProduct.aspx.cs" Inherits="EcommerceProject.ViewOneProduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style7 {
            width: 1088px;
            height: 40px;
        }
        .auto-style9 {
            width: 298px;
            height: 40px;
        }
        .auto-style10 {
            width: 298px;
        }
        .auto-style11 {
            width: 1088px;
        }
        .auto-style12 {
            width: 74px;
        }
        .auto-style13 {
            width: 150px;
        }
        .auto-style14 {
            width: 74px;
            height: 38px;
        }
        .auto-style15 {
            width: 150px;
            height: 38px;
        }
        .auto-style16 {
            height: 38px;
        }
        .auto-style18 {
            height: 38px;
            width: 298px;
        }
        .auto-style19 {
            width: 76px;
        }
        .auto-style20 {
            width: 76px;
            height: 38px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style10">&nbsp;</td>
            <td class="auto-style10">&nbsp;</td>
            <td class="auto-style11">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style9">&nbsp;</td>
            <td class="auto-style9">
                <asp:Panel ID="Panel1" runat="server">
                    <table class="w-100">
                        <tr>
                            <td>
                                <asp:Image ID="prodimage" runat="server" Height="385px" Width="375px" />
                            </td>
                        </tr>
                    </table>
                </asp:Panel>
            </td>
            <td class="auto-style7">
                <asp:Panel ID="Panel2" runat="server">
                    <table class="w-100">
                        <tr>
                            <td class="auto-style19">&nbsp;</td>
                            <td class="auto-style13">&nbsp;</td>
                            <td class="auto-style10">&nbsp;</td>
                            <td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style20"></td>
                            <td class="auto-style15">
                                <asp:Label ID="Label8" runat="server" Text="Category" Font-Bold="True"></asp:Label>
                            </td>
                            <td class="auto-style18"><span>
                                <asp:Label ID="lblcategory" runat="server" Text="Label" Font-Bold="True"></asp:Label>
                                </span></td>
                            <td class="auto-style16"></td>
                        </tr>
                        <tr>
                            <td class="auto-style19">&nbsp;</td>
                            <td class="auto-style13">&nbsp;</td>
                            <td class="auto-style10">&nbsp;</td>
                            <td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style19">&nbsp;</td>
                            <td class="auto-style13">
                                <asp:Label ID="Label9" runat="server" Text="Name" Font-Bold="True"></asp:Label>
                            </td>
                            <td class="auto-style10"><span>
                                <asp:Label ID="lblname" runat="server" Text="Label" Font-Bold="True"></asp:Label>
                                </span></td>
                            <td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style20"></td>
                            <td class="auto-style15"></td>
                            <td class="auto-style18"></td>
                            <td class="auto-style16"></td>
                        </tr>
                        <tr>
                            <td class="auto-style19">&nbsp;</td>
                            <td class="auto-style13"><span>
                                <asp:Label ID="Label2" runat="server" Text="Price" Font-Bold="True"></asp:Label>
                                </span></td>
                            <td class="auto-style10"><span>
                                <asp:Label ID="lblprice" runat="server" Text="Label" Font-Bold="True"></asp:Label>
                                </span></td>
                            <td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style19">&nbsp;</td>
                            <td class="auto-style13">&nbsp;</td>
                            <td class="auto-style10">&nbsp;</td>
                            <td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style19">&nbsp;</td>
                            <td class="auto-style13"><span>
                                <asp:Label ID="Label3" runat="server" Text="Description" Font-Bold="True"></asp:Label>
                                </span></td>
                            <td class="auto-style10"><span>
                                <asp:Label ID="lbldescription" runat="server" Text="Label" Font-Bold="True"></asp:Label>
                                </span></td>
                            <td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style20"></td>
                            <td class="auto-style15"></td>
                            <td class="auto-style18"></td>
                            <td class="auto-style16">&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style19">&nbsp;</td>
                            <td class="auto-style13">
                                <asp:Label ID="Label7" runat="server" Text="Quantity" Font-Bold="True"></asp:Label>
                            </td>
                            <td class="auto-style10">
                                <asp:TextBox ID="txtquantity" runat="server" OnTextChanged="txtstock_TextChanged" TextMode="Number" min="1" AutoPostBack="True"></asp:TextBox>
                            </td>
                            <td>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtquantity" ErrorMessage="Provide stock" ValidationGroup="CartGroup"></asp:RequiredFieldValidator>
                            </td>
                        </tr>
                        <tr>
                            <td class="auto-style19">&nbsp;</td>
                            <td class="auto-style13">&nbsp;</td>
                            <td class="auto-style10">
                                <asp:Label ID="lblstkavilable" runat="server" Text="Label" Visible="False"></asp:Label>
                            </td>
                            <td>&nbsp;</td>
                        </tr>
                        <tr>
                            <td class="auto-style20"></td>
                            <td class="auto-style15"></td>
                            <td class="auto-style18"></td>
                            <td class="auto-style16"></td>
                        </tr>
                        <tr>
                            <td class="auto-style19"><span>
                                <asp:Button ID="BtnAddCart" runat="server" OnClick="BtnAddCart_Click" Text="Add to Cart" ValidationGroup="CartGroup"/>
                                </span></td>
                            <td class="auto-style13">
                                <span>
                                <asp:Button ID="BtnContinue" runat="server" OnClick="BtnContinue_Click" Text="Continue" />
                                </span>
                            </td>
                            <td class="auto-style10">
                                <asp:Button ID="BtnToCart" runat="server" OnClick="BtnToCart_Click" Text="Go to Cart" />
                            </td>
                            <td>&nbsp;</td>
                        </tr>
                    </table>
                </asp:Panel>
            </td>
        </tr>
        <tr>
            <td class="auto-style10">&nbsp;</td>
            <td class="auto-style10">&nbsp;</td>
            <td class="auto-style11">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style10">&nbsp;</td>
            <td class="auto-style10">&nbsp;</td>
            <td class="auto-style11">
                <asp:Label ID="lblcart" runat="server" Text="Label" Visible="False"></asp:Label>
            </td>
        </tr>
    </table>
</asp:Content>
