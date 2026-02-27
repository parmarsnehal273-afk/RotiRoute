<%@ Page Title="" Language="C#" MasterPageFile="~/deliverypartner/delivery.master" AutoEventWireup="true" CodeFile="otpverifydeliveraspx.aspx.cs" Inherits="deliverypartner_otpverifydeliveraspx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    
<div class="otp-box shadow text-center">
    <h4 class="mb-2">OTP Verification</h4>
    <p class="text-muted mb-4">Enter the 4 digit code</p>

    <div class="d-flex justify-content-between mb-4">

       <%--- <input type="text" maxlength="1" class="form-control text-center otp-input">
        <input type="text" maxlength="1" class="form-control text-center otp-input">
        <input type="text" maxlength="1" class="form-control text-center otp-input">
        <input type="text" maxlength="1" class="form-control text-center otp-input"> ---%>

        <asp:TextBox ID="txtOTP" runat="server" CssClass="form-control text-center otp-input" placeholder="Enter OTP"></asp:TextBox>
    </div>

   <!-- <button class="btn btn-verify text-white w-100" onclick="verifyOTP()">Verify OTP</button> -->
    <asp:LinkButton ID="LinkButton1" runat="server" OnClick="LinkButton1_Click" CssClass="btn btn-verify text-white w-100">Verify OTP</asp:LinkButton>

    <div id="msg" class="mt-3"></div>
</div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

