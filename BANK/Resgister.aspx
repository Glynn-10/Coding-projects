<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Resgister.aspx.cs" Inherits="BANK.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 67%;
            height: 29px;
        }
        .auto-style8 {
            width: 15px;
            height: 23px;
        }
        .auto-style9 {
            width: 324px;
            height: 23px;
        }
        .auto-style10 {
            height: 23px;
        }
        .auto-style11 {
            width: 271px;
            height: 23px;
            font-size: x-large;
        }
        .auto-style22 {
            width: 271px;
            height: 30px;
            text-align: right;
        }
        .auto-style23 {
            width: 15px;
            height: 30px;
        }
        .auto-style24 {
            width: 324px;
            height: 30px;
        }
        .auto-style25 {
            height: 30px;
        }
        .auto-style26 {
            width: 271px;
            height: 30px;
        }
        .auto-style27 {
            width: 271px;
            height: 25px;
            text-align: right;
        }
        .auto-style28 {
            width: 15px;
            height: 25px;
        }
        .auto-style29 {
            width: 324px;
            height: 25px;
        }
        .auto-style30 {
            height: 25px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td class="auto-style11"><strong>Register To Billion Bank</strong></td>
                <td class="auto-style8"></td>
                <td class="auto-style9"></td>
                <td class="auto-style10"></td>
            </tr>
            <tr>
                <td class="auto-style22">
                    <asp:Label ID="lblName" runat="server" Text="Name "></asp:Label>
                </td>
                <td class="auto-style23"></td>
                <td class="auto-style24">
                    <asp:TextBox ID="txtName" runat="server" Width="141px"></asp:TextBox>
                </td>
                <td class="auto-style25">
                    <asp:RequiredFieldValidator ID="rvfName" runat="server" ControlToValidate="txtName" ErrorMessage="Please Enter Name"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style22">
                    <asp:Label ID="lblSurname" runat="server" Text="Surname"></asp:Label>
                </td>
                <td class="auto-style23"></td>
                <td class="auto-style24">
                    <asp:TextBox ID="txtSurname" runat="server" Width="138px"></asp:TextBox>
                </td>
                <td class="auto-style25">
                    <asp:RequiredFieldValidator ID="rvfSurname" runat="server" ControlToValidate="txtSurname" ErrorMessage="Please Enter Surname!"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style22">
                    <asp:Label ID="lblIDNumber" runat="server" Text="ID Number"></asp:Label>
                </td>
                <td class="auto-style23"></td>
                <td class="auto-style24">
                    <asp:TextBox ID="txtIdNumber" runat="server" Width="140px"></asp:TextBox>
                </td>
                <td class="auto-style25">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style22">
                    <asp:Label ID="lblAddress" runat="server" Text="Address"></asp:Label>
                </td>
                <td class="auto-style23">&nbsp;</td>
                <td class="auto-style24">
                    <asp:TextBox ID="txtAddress" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style25">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style22">
                    <asp:Label ID="lblContactNumber" runat="server" Text="Contact Number"></asp:Label>
                </td>
                <td class="auto-style23">&nbsp;</td>
                <td class="auto-style24">
                    <asp:TextBox ID="txtContactNumber" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style25">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style22">
                    <asp:Label ID="lblSecurityQuestion" runat="server" Text="Security Question"></asp:Label>
                </td>
                <td class="auto-style23">&nbsp;</td>
                <td class="auto-style24">
                    <asp:TextBox ID="txtSecurityQuestion" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style25">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style22">
                    <asp:Label ID="lblSecurityAnswer" runat="server" Text="Security Answer"></asp:Label>
                </td>
                <td class="auto-style23">&nbsp;</td>
                <td class="auto-style24">
                    <asp:TextBox ID="txtSecurityAnswer" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style25">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style27">
                    <asp:Label ID="lblEmailAddress" runat="server" Text="Email Address"></asp:Label>
                </td>
                <td class="auto-style28"></td>
                <td class="auto-style29">
                    <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style30">
                    <asp:RegularExpressionValidator ID="regEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Please enter valid email address" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style22">
                    <asp:Label ID="lblConfirmEmail" runat="server" Text="Confirm Email"></asp:Label>
                </td>
                <td class="auto-style23"></td>
                <td class="auto-style24">
                    <asp:TextBox ID="txtConfirmEmail" runat="server" Width="139px"></asp:TextBox>
                </td>
                <td class="auto-style25">
                    <asp:CompareValidator ID="cvConfirmEmail" runat="server" ControlToCompare="txtEmail" ControlToValidate="txtConfirmEmail" ErrorMessage="Invalid Email!"></asp:CompareValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style22">
                    <asp:Label ID="lblPassword" runat="server" Text="Enter Password"></asp:Label>
                </td>
                <td class="auto-style23">&nbsp;</td>
                <td class="auto-style24">
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" MaxLength="5"></asp:TextBox>
                </td>
                <td class="auto-style25">
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style22">
                    <asp:Label ID="lblAccount" runat="server" Text="Already have an account?"></asp:Label>
                </td>
                <td class="auto-style23"></td>
                <td class="auto-style24">
                    <asp:HyperLink ID="hlGoToLogin" runat="server" NavigateUrl="~/Login.aspx">Login</asp:HyperLink>
                </td>
                <td class="auto-style25">
                </td>
            </tr>
            <tr>
                <td class="auto-style26">
                    <asp:Label ID="Label7" runat="server" Text="Label"></asp:Label>
                </td>
                <td class="auto-style23"></td>
                <td class="auto-style24">
                    <asp:Button ID="btnSubmit" runat="server" OnClick="btnSubmit_Click" Text="Submit" />
                </td>
                <td class="auto-style25"></td>
            </tr>
        </table>
    </form>
</body>
</html>
