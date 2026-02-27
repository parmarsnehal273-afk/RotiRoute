<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="Logincss.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

   <div class="login-container">
        <h2>Login</h2>
        
            <div class="input-group">
                <label for="EmailAddress" class="form-label">EmailAddress</label>
                <asp:TextBox ID="Emailaddress" CssClass="form-control" runat="server"></asp:TextBox>
                
            </div>
            <div class="input-group">
                <label for="password" class="form-label">Password</label>
                <asp:TextBox ID="password" CssClass="form-control" runat="server"></asp:TextBox>
                
            </div>
       <asp:LinkButton ID="btnlogin" CssClass="form-control btn" runat="server" OnClick="btnlogin_Click">Login</asp:LinkButton>
       <br />
            <!-- <p class="text-center mt-3">Don't have an account? <a href="RegisterForm.aspx">Register</a></p>-->
    </div>
    </form>
    </body>
</html>
