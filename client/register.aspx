<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="register.aspx.cs" Inherits="register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <section class="d-flex justify-content-center align-items-center m-5">
        <div class="card shadow p-4" style="max-width: 500px; width:100%;">
            <h2 class="text-center mb-4">Create Account</h2>
                <div class="mb-3">
                    <label class="form-label">Full Name</label>
                 <asp:TextBox ID="Txtfullname" CssClass="form-control" placeholder="Enter your Full Name" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="Txtfullname" ForeColor="Red" runat="server" ErrorMessage="Please enter name"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" ControlToValidate="Txtfullname" ValidationExpression="[A-Za-z\s]{1,50}" ForeColor="Red" runat="server" ErrorMessage="Enter name in Alfabatic character between 1 to 50"></asp:RegularExpressionValidator>
                </div>
                <div class="mb-3">
                    <label class="form-label">Email address</label>
                  <asp:TextBox ID="Txtemail" CssClass="form-control" placeholder="you@example.com" runat="server"></asp:TextBox>
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="Txtemail" ForeColor="Red" runat="server" ErrorMessage="Please enter email"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" ControlToValidate="Txtemail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ForeColor="Red" runat="server" ErrorMessage="invalid email Address ...Please Email in perfact formate lik ex.abc@xyz.com "></asp:RegularExpressionValidator>
                
                </div>
               <div class="mb-3">
                    <label class="form-label">Mobile</label>
                   <asp:TextBox ID="Txtmob" CssClass="form-control" placeholder="Mobile" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="Txtmob" ForeColor="Red" runat="server" ErrorMessage="please enter mobile number"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator3" ControlToValidate="Txtmob" ValidationExpression="\d{10}" ForeColor="Red" runat="server" ErrorMessage="Mobile number must be in 10 digit number"></asp:RegularExpressionValidator>
                
                </div>
                <div class="mb-3">
                    <label class="form-label">Password</label>
                   <asp:TextBox ID="Txtpassword" CssClass="form-control" placeholder="Create password" runat="server" TextMode="Password"></asp:TextBox>
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator4" ControlToValidate="Txtpassword" ForeColor="Red" runat="server" ErrorMessage="Please enter Password"></asp:RequiredFieldValidator>
                      <asp:RegularExpressionValidator ID="RegularExpressionValidator4" ControlToValidate="Txtpassword" ValidationExpression="(?=^.{8,20}$)(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*[!@#$%^&amp;*()_+}{&quot;:;'?/&gt;.&lt;,])(?!.*\s).*$" ForeColor="Red" runat="server" ErrorMessage=" It expects atleast 1 small-case letter, 1 Capital letter, 1 digit, 1 special character and the length should be between 6-10 characters"></asp:RegularExpressionValidator>
                
                </div>
                <div class="mb-3">
                    <label class="form-label">Confirm Password</label>
                    <asp:TextBox ID="Txtconpassword" Cssclass="form-control" placeholder="Confirm password" runat="server" TextMode="Password"></asp:TextBox>
                      <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="Txtconpassword" ForeColor="Red" runat="server" ErrorMessage="Please enter conform password"></asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="CompareValidator1" ControlToCompare="Txtpassword" ControlToValidate="Txtconpassword" ForeColor="Red" runat="server" ErrorMessage="must enter password same as password fild .this is invalid Password"></asp:CompareValidator>
                </div>
            <asp:LinkButton CssClass="btn btn-warning" ID="btnReg" Onclick="btnReg_Click" runat="server">Register</asp:LinkButton>
              
            <p class="text-center mt-3">Already have an account? <a href="login.aspx">Login</a></p>
        </div>
    </section>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

