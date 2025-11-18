<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="BANK.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
            height: 288px;
        }
        .auto-style5 {
            height: 20px;
            font-size: xx-large;
            width: 129px;
        }
        .auto-style6 {
            height: 46px;
            width: 129px;
        }
        .auto-style10 {
            height: 46px;
            width: 29px;
        }
        .auto-style11 {
            height: 46px;
        }
        .auto-style12 {
            height: 45px;
            width: 129px;
            text-align: right;
        }
        .auto-style13 {
            height: 45px;
            width: 29px;
        }
        .auto-style14 {
            height: 45px;
        }
        .auto-style15 {
            height: 20px;
            width: 29px;
        }
        .auto-style16 {
            height: 20px;
        }
        .auto-style17 {
            height: 46px;
            width: 129px;
            text-align: right;
        }
        .auto-style18 {
            height: 20px;
            width: 360px;
        }
        .auto-style19 {
            height: 46px;
            width: 360px;
        }
        .auto-style20 {
            height: 45px;
            width: 360px;
        }
    </style>
</head>
<body style="height: 425px; width: 997px">
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td class="auto-style5">Login </td>
                <td class="auto-style15"></td>
                <td class="auto-style18"></td>
                <td class="auto-style16"></td>
            </tr>
            <tr>
                <td class="auto-style17">
                    <asp:Label ID="lblEmailAddress" runat="server" Text="Email Address"></asp:Label>
                </td>
                <td class="auto-style10"></td>
                <td class="auto-style19">
                    <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style11">
                    <asp:RegularExpressionValidator ID="regEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Please enter valid email address" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style12">
                    <asp:Label ID="lblPassword" runat="server" Text="Password"></asp:Label>
                </td>
                <td class="auto-style13"></td>
                <td class="auto-style20">
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
                </td>
                <td class="auto-style14"></td>
            </tr>
            <tr>
                <td class="auto-style6"></td>
                <td class="auto-style10"></td>
                <td class="auto-style19">
                    <asp:Button ID="btnLoginIn" runat="server" Text="Login" OnClick="btnLoginIn_Click" />
                </td>
                <td class="auto-style11"></td>
            </tr>
            <tr>
                <td class="auto-style6">&nbsp;</td>
                <td class="auto-style10">&nbsp;</td>
                <td class="auto-style19">
                    <asp:Button ID="btnRecoverPassword" runat="server" OnClick="btnRecoverPassword_Click" Text="Recover Password" />
                </td>
                <td class="auto-style11">&nbsp;</td>
            </tr>
        </table>
    </form>
</body>
</html>
