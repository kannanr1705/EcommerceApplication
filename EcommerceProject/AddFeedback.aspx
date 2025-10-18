<%@ Page Title="" Language="C#" MasterPageFile="~/Site3.Master" AutoEventWireup="true" CodeBehind="AddFeedback.aspx.cs" Inherits="EcommerceProject.AddFeedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            height: 38px;
        }
        .auto-style2 {
            width: 162px;
        }
        .auto-style3 {
            height: 38px;
            width: 162px;
        }
        .auto-style4 {
            width: 207px;
        }
        .auto-style5 {
            height: 38px;
            width: 207px;
        }
        .auto-style6 {
            width: 262px;
        }
        .auto-style7 {
            height: 38px;
            width: 262px;
        }
        .auto-style8 {
            width: 162px;
            height: 60px;
        }
        .auto-style9 {
            width: 207px;
            height: 60px;
        }
        .auto-style10 {
            width: 262px;
            height: 60px;
        }
        .auto-style11 {
            height: 60px;
        }
        .auto-style12 {
            width: 495%
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4">
                <asp:Label ID="lblProductstoReview" runat="server" Text="Label" Visible="False"></asp:Label>
            </td>
            <td class="auto-style6">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4">
                <asp:Panel ID="Panel1" runat="server" Visible="False">
                    <table class="auto-style12">
                        <tr>
                            <span >
                            <td class="auto-style4">&nbsp;</td>
                            <td class="auto-style6">&nbsp;</td>
                            <td>&nbsp;</td>
                            </span>
                        </tr>
                        <tr>
                            <span >
                            <td class="auto-style5">
                                <asp:Label ID="Label1" runat="server" Text="Select Product"></asp:Label>
                            </td>
                            <td class="auto-style7">
                                <asp:DropDownList ID="DropDownList1" runat="server">
                                </asp:DropDownList>
                            </td>
                            <td class="auto-style1">
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="DropDownList1" ErrorMessage="Select Product"></asp:RequiredFieldValidator>
                            </td>
                            </span>
                        </tr>
                        <tr>
                            <span >
                            <td class="auto-style4">&nbsp;</td>
                            <td class="auto-style6">&nbsp;</td>
                            <td>&nbsp;</td>
                            </span>
                        </tr>
                        <tr>
                            <span >
                            <td class="auto-style9"><span>
                                <asp:Label ID="Label2" runat="server" Text="Review Message"></asp:Label>
                                </span></td>
                            <td class="auto-style10">
                                <asp:TextBox ID="txtReview" runat="server" TextMode="MultiLine"></asp:TextBox>
                            </td>
                            <td class="auto-style11">
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtReview" ErrorMessage="Provide the Review"></asp:RequiredFieldValidator>
                            </td>
                            </span>
                        </tr>
                        <tr>
                            <span >
                            <td class="auto-style4">&nbsp;</td>
                            <td class="auto-style6">&nbsp;</td>
                            <td>&nbsp;</td>
                            </span>
                        </tr>
                        <tr>
                            <span >
                            <td class="auto-style4">
                                <asp:Label ID="Label3" runat="server" Text="Rating"></asp:Label>
                            </td>
                            <td class="auto-style6">
                                <asp:TextBox ID="txtRating" runat="server" TextMode="Number"></asp:TextBox>
                            </td>
                            <td>
                                <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="txtRating" ErrorMessage="Rating should be between 1 and 5." MaximumValue="5" MinimumValue="1" Type="Integer"></asp:RangeValidator>
                            </td>
                            </span>
                        </tr>
                        <tr>
                            <span >
                            <td class="auto-style4">&nbsp;</td>
                            <td class="auto-style6">&nbsp;</td>
                            <td>&nbsp;</td>
                            </span>
                        </tr>
                        <tr>
                            <span >
                            <td class="auto-style4">&nbsp;</td>
                            <td class="auto-style6">
                                <asp:Button ID="btnAddReview" runat="server" OnClick="btnAddReview_Click" Text="Add Review" />
                            </td>
                            <td>&nbsp;</td>
                            </span>
                        </tr>
                        <tr>
                            <span >
                            <td class="auto-style4">&nbsp;</td>
                            <td class="auto-style6">&nbsp;</td>
                            <td>&nbsp;</td>
                            </span>
                        </tr>
                        <tr>
                            <span >
                            <td class="auto-style4">&nbsp;</td>
                            <td class="auto-style6">
                                <asp:Label ID="lblReview" runat="server" Text="Label" Visible="False"></asp:Label>
                            </td>
                            <td>&nbsp;</td>
                            </span>
                        </tr>
                    </table>
                </asp:Panel>
            </td>
            <td class="auto-style6">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">&nbsp;</td>
            <td class="auto-style4">&nbsp;</td>
            <td class="auto-style6">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        </table>
</asp:Content>
