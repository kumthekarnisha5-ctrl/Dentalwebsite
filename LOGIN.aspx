<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LOGIN.aspx.cs" Inherits="PROJECT.LOGIN" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dentist Login</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
        }

        .login-box {
            width: 350px;
            margin: 100px auto;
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

        .btn-login {
            width: 100%;
            padding: 10px;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn-login:hover {
            background-color: #0056b3;
        }

        .register-link {
            text-align: center;
            margin-top: 15px;
        }

        .error {
            color: red;
            text-align: center;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="login-box">
            <asp:HyperLink ID="lnkBack" runat="server" 
    NavigateUrl="HOME.aspx" 
    CssClass="back-arrow">
     Home
</asp:HyperLink>
            <h2>Login</h2>

            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                placeholder="Email"></asp:TextBox>

            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control"
                placeholder="Password" TextMode="Password"></asp:TextBox>

            <asp:Button ID="btnLogin" runat="server"
                Text="Login"
                CssClass="btn-login"
                OnClick="btnLogin_Click" />

            <br />

            <asp:Label ID="lblMessage" runat="server" CssClass="error"></asp:Label>

            <div class="register-link">
                <p>New user?
                    <asp:HyperLink ID="HyperLink1" runat="server"
                        NavigateUrl="REGISTER.aspx">
                        Register here
                    </asp:HyperLink>
                </p>
            </div>

        </div>

    </form>
</body>
</html>