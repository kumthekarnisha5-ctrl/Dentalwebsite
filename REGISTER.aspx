<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="REGISTER.aspx.cs" Inherits="PROJECT.REGISTER" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dentist Registration</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
        }

        .register-box {
            width: 400px;
            margin: 80px auto;
            padding: 50px;
            background: #ffffff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        .form-control {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .btn-register {
            width: 100%;
            padding: 10px;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn-register:hover {
            background-color: #218838;
        }

        .message {
            text-align: center;
            margin-top: 10px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="register-box">

    

    <h2>Register</h2>

    <asp:TextBox ID="txtName" runat="server" CssClass="form-control"
        placeholder="Full Name"></asp:TextBox>

    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
        placeholder="Email"></asp:TextBox>

    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control"
        TextMode="Password" placeholder="Password"></asp:TextBox>

    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control"
        TextMode="Password" placeholder="Confirm Password"></asp:TextBox>

    <asp:Button ID="btnRegister" runat="server"
        Text="Register"
        CssClass="btn-register"
        OnClick="btnRegister_Click" />

    <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>
                        <div class="login-link">
                <p>Already register?
                    <asp:HyperLink ID="HyperLink" runat="server"
                        NavigateUrl="LOGIN.aspx">
                        Login
                        </asp:HyperLink>
            <asp:Label ID="Label1" runat="server" CssClass="error"></asp:Label>

</div>

    </form>
</body>
</html>