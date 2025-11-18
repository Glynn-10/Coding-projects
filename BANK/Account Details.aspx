<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Account Details.aspx.cs" Inherits="BANK.Account_Details" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            height: 23px;
        }
        .auto-style2 {
            height: 23px;
            width: 276px;
        }
        .auto-style3 {
            width: 276px;
        }
        .auto-style6 {
            height: 23px;
            width: 276px;
            font-size: xx-large;
        }
        .auto-style8 {
            height: 41px;
            width: 276px;
            text-align: right;
        }
        .auto-style9 {
            height: 41px;
        }
        .auto-style10 {
            height: 40px;
            width: 276px;
            text-align: right;
        }
        .auto-style11 {
            height: 40px;
        }
        .auto-style13 {
            height: 41px;
            width: 378px;
        }
        .auto-style14 {
            height: 40px;
            width: 378px;
        }
        .auto-style16 {
            width: 48%;
            height: 315px;
        }
        .auto-style17 {
            height: 23px;
            width: 378px;
        }
        .auto-style18 {
            width: 378px;
        }
        .auto-style19 {
            width: 378px;
            text-align: center;
        }
        .auto-style20 {
            height: 23px;
            width: 378px;
            text-align: right;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style16">
            <tr>
                <td class="auto-style6"><strong>Account Details</strong></td>
                <td class="auto-style17">&nbsp;</td>
                <td class="auto-style1">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style6">&nbsp;</td>
                <td class="auto-style20">
                    <asp:Label ID="lblCurrentBalance" runat="server" Text="Current Balance"></asp:Label>
                </td>
                <td class="auto-style1">
                    <asp:TextBox ID="txtCurrentBalance" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style8">
                    <asp:Label ID="lblAccountNumber" runat="server" Text="Account Number"></asp:Label>
                </td>
                <td class="auto-style13">
                    <asp:TextBox ID="txtAccountNumber" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style9"></td>
            </tr>
            <tr>
                <td class="auto-style10">
                    <asp:Label ID="lblCreationDate" runat="server" Text="Creation Date"></asp:Label>
                </td>
                <td class="auto-style14">
                    <asp:TextBox ID="txtCreationDate" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style11"></td>
            </tr>
            <tr>
                <td class="auto-style10">&nbsp;</td>
                <td class="auto-style14">&nbsp;</td>
                <td class="auto-style11"></td>
            </tr>
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td class="auto-style17">&nbsp;</td>
                <td class="auto-style1">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style19">
                    <asp:Button ID="btnTransferMoney" runat="server" OnClick="btnTransferMoney_Click" Text="Transfer Money" />
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style18">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <div>
        </div>
    </form>
</body>
</html>
