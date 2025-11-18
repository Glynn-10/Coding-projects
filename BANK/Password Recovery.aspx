<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Password Recovery.aspx.cs" Inherits="BANK.Password_Recovery" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style2 {
            height: 25px;
        }
        .auto-style3 {
            width: 461px;
            height: 25px;
        }
        .auto-style4 {
            height: 25px;
            width: 265px;
            font-size: x-large;
        }
        .auto-style7 {
            height: 25px;
            width: 265px;
            font-size: xx-large;
        }
        .auto-style8 {
            width: 265px;
            text-align: right;
            height: 39px;
        }
        .auto-style9 {
            width: 461px;
            height: 39px;
        }
        .auto-style10 {
            height: 39px;
        }
        .auto-style11 {
            width: 265px;
            text-align: right;
            height: 38px;
        }
        .auto-style12 {
            width: 461px;
            height: 38px;
        }
        .auto-style13 {
            height: 38px;
        }
        .auto-style14 {
            width: 265px;
            text-align: right;
            height: 40px;
        }
        .auto-style15 {
            width: 461px;
            height: 40px;
        }
        .auto-style16 {
            height: 40px;
        }
        .auto-style17 {
            width: 265px;
            text-align: right;
            height: 37px;
        }
        .auto-style18 {
            width: 461px;
            height: 37px;
            text-align: center;
        }
        .auto-style19 {
            height: 37px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table style="width:100%;">
            <tr>
                <td class="auto-style7"><strong>Password Recovery </strong></td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2"></td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style8">
                    <asp:Label ID="lblEmail" runat="server" Text="Email Adress"></asp:Label>
                </td>
                <td class="auto-style9">
                    <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style10"></td>
            </tr>
            <tr>
                <td class="auto-style11">
                    <asp:Label ID="lblSecurityQuestion" runat="server" Text="SecurityQuestion"></asp:Label>
                </td>
                <td class="auto-style12">
                    <asp:TextBox ID="txtSecurityQuestion" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style13"></td>
            </tr>
            <tr>
                <td class="auto-style11">
                    <asp:Label ID="lblSecurityAnswer" runat="server" Text="Security Answer"></asp:Label>
                </td>
                <td class="auto-style12">
                    <asp:TextBox ID="txtSecurityAnswer" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style13"></td>
            </tr>
            <tr>
                <td class="auto-style14">
                    <asp:Label ID="lblNewPassword" runat="server" Text="New Password"></asp:Label>
                </td>
                <td class="auto-style15">
                    <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password"></asp:TextBox>
                </td>
                <td class="auto-style16"></td>
            </tr>
            <tr>
                <td class="auto-style17"></td>
                <td class="auto-style18">
                    <asp:Button ID="btnSubmit" runat="server" OnClick="Button1_Click" Text="Submit" />
                </td>
                <td class="auto-style19"></td>
            </tr>
        </table>
        <div>
        </div>
    </form>
</body>
</html>
