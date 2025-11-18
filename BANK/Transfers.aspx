<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Transfers.aspx.cs" Inherits="BANK.Transfers" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 35%;
            height: 160px;
        }
        .auto-style2 {
            font-size: x-large;
        }
        .auto-style3 {
            width: 157px;
        }
        .auto-style5 {
            text-align: center;
            width: 209px;
            height: 36px;
        }
        .auto-style7 {
            width: 157px;
            text-align: right;
            height: 34px;
        }
        .auto-style8 {
            width: 209px;
            height: 34px;
        }
        .auto-style9 {
            height: 34px;
        }
        .auto-style10 {
            width: 209px;
        }
        .auto-style12 {
            width: 157px;
            text-align: right;
            height: 36px;
        }
        .auto-style13 {
            width: 209px;
            height: 36px;
        }
        .auto-style14 {
            height: 36px;
        }
        .auto-style15 {
            width: 157px;
            text-align: right;
            height: 35px;
        }
        .auto-style16 {
            width: 209px;
            height: 35px;
        }
        .auto-style17 {
            height: 35px;
        }
        .auto-style18 {
            width: 157px;
            text-align: right;
            height: 41px;
        }
        .auto-style19 {
            width: 209px;
            height: 41px;
        }
        .auto-style20 {
            height: 41px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td class="auto-style3"><strong><span class="auto-style2">Tranfer Money</span></strong> </td>
                <td class="auto-style10">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style10">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style12">
                    <asp:Label ID="lblAccountNumber" runat="server" Text="Account Number "></asp:Label>
                </td>
                <td class="auto-style13">
                    <asp:TextBox ID="txtAccountNumber" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style14"></td>
            </tr>
            <tr>
                <td class="auto-style12">
                    <asp:Label ID="lblName" runat="server" Text="Name "></asp:Label>
                </td>
                <td class="auto-style13">
                    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style14"></td>
            </tr>
            <tr>
                <td class="auto-style12">
                    <asp:Label ID="Email" runat="server" Text="Email"></asp:Label>
                </td>
                <td class="auto-style13">
                    <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style14"></td>
            </tr>
            <tr>
                <td class="auto-style15">
                    <asp:Label ID="lblSourceAccount" runat="server" Text="Source Account"></asp:Label>
                </td>
                <td class="auto-style16">
                    <asp:TextBox ID="txtSourceAccount" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style17"></td>
            </tr>
            <tr>
                <td class="auto-style18">
                    <asp:Label ID="lblDestinationAccount" runat="server" Text="Destination Account"></asp:Label>
                </td>
                <td class="auto-style19">
                    <asp:TextBox ID="txtDestinationAccount" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style20"></td>
            </tr>
            <tr>
                <td class="auto-style7">
                    <asp:Label ID="lblAmount" runat="server" Text="Amount "></asp:Label>
                </td>
                <td class="auto-style8">
                    <asp:TextBox ID="txtAmount" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style9"></td>
            </tr>
            <tr>
                <td class="auto-style12"></td>
                <td class="auto-style5">
                    <asp:Button ID="btnTranfer" runat="server" Text="Transfer " OnClick="btnTranfer_Click" />
                </td>
                <td class="auto-style14"></td>
            </tr>
        </table>
    </form>
</body>
</html>
