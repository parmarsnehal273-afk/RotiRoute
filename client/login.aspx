<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
      <section class="d-flex justify-content-center align-items-center" style="height:80vh;">
        <div class="card shadow p-4" style="max-width: 400px; width:100%;">
            <h2 class="text-center mb-4">Login</h2>
            <div>
                <div class="mb-3">
                    <label for="exampleInputEmail" class="form-label">Email address</label>
                    <asp:TextBox ID="Txtemail" Cssclass="form-control" placeholder="you@example.com" runat="server"></asp:TextBox>
                    
                </div>
                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <asp:TextBox ID="Txtpassword" Cssclass="form-control" placeholder="Enter your password"  TextMode="Password" runat="server"></asp:TextBox>
                   
                 
                </div>
                <asp:LinkButton CssClass="btn btn-warning" ID="btnid" Onclick="btnid_Click"  runat="server">Login</asp:LinkButton>
                
            </div>
            <p class="text-center mt-3">Don't have an account? <a href="register.aspx">Register</a></p>
        </div>
    </section>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

