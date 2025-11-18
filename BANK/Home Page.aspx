<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home Page.aspx.cs" Inherits="BANK.Home_Page" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            height: 517px;
            width: 964px;
        }
        .auto-style2 {
            font-size: xx-large;
            width: 361px;
        }
        .auto-style3 {
            width: 361px;
        }
        .auto-style4 {
            width: 14px;
        }
        .auto-style5 {
            width: 100%;
            height: 227px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auto-style1">
            <table class="auto-style5">
                <tr>
                    <td class="auto-style2"><strong>Billion Bank Home Page </strong> </td>
                    <td class="auto-style4"><strong></strong></td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;<asp:Label ID="lblBalance" runat="server" Text="Available Balance "></asp:Label>
                        <asp:TextBox ID="txtBalance" runat="server" TextMode="Number" Width="56px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <%--<tr>
                    <td class="auto-style3">
                        <asp:Button ID="btnTransfer" runat="server" OnClick="btnTransfer_Click" Text="Account Details/Transfer" />
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>--%>
                <tr>
                    <td class="auto-style3">
                        <asp:Button ID="btnTransfer_AccountDetails" runat="server" OnClick="btnTransfer_AccountDetails_Click" Text="Account Deatils/Transfer Money" />
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td>
                        <asp:Button ID="btnLogOut" runat="server" OnClick="btnLogOut_Click" Text="Log Out " />
                    </td>
                    <td>
                        <asp:Button ID="btnNewAccount" runat="server" OnClick="btnNewAccount_Click" Text="New Account " />
                    </td>
                </tr>
            </table>
&nbsp;</div>
    </form>
</body>
</html>
