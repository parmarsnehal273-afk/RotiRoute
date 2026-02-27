<%@ Page Title="" Language="C#" MasterPageFile="~/deliverypartner/delivery.master" AutoEventWireup="true" CodeFile="Changepasswordaspx.aspx.cs" Inherits="deliverypartner_Changepasswordaspx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
      <section class="d-flex justify-content-center align-items-center m-5">
        <div class="card shadow p-4" style="max-width: 600px; width:100%;">
            <h2 class="text-center mb-4">Change Password</h2>
                <div class="mb-3">
                    <label class="form-label">Old Password</label>
                 <asp:TextBox ID="txtoldpass" CssClass="form-control" placeholder="Enter your old Password" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtoldpass" ForeColor="Red" runat="server" ErrorMessage="Please enter old password"></asp:RequiredFieldValidator>
                 </div>
            <div class="mb-3">
                    <label class="form-label">New Password</label>
                 <asp:TextBox ID="txtnewpass" CssClass="form-control" placeholder="Enter your New Password" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txtnewpass" ForeColor="Red" runat="server" ErrorMessage="Please enter new password"></asp:RequiredFieldValidator>
                 </div>
            <div class="mb-3">
                    <label class="form-label">Confirm Password</label>
                 <asp:TextBox ID="txtconfirmpass" CssClass="form-control" placeholder="Enter your confirm Password" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtconfirmpass" ForeColor="Red" runat="server" ErrorMessage="Please enter confirm password"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtnewpass" ControlToValidate="txtconfirmpass" ForeColor="Red" ErrorMessage="Must enter password same as password fild. this is invalid password"></asp:CompareValidator>
                 </div>
             <asp:LinkButton CssClass="btn btn-primary" ID="btnchangepas" OnClick="btnchangepas_Click" runat="server">Change Password</asp:LinkButton>
            </div>
        </section>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

