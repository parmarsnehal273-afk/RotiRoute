<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="OTPVerification.aspx.cs" Inherits="client_OTPVerification" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
            .otp-box {
        background: #fff;
        padding: 35px;
        border-radius: 15px;
        width: 100%;
        margin:150px auto;
        max-width: 400px;
    }

    .otp-input {
        width: 200px;
        height: 60px;
        margin:auto;
        font-size: 22px;
        border-radius: 10px;
        border: 2px solid #ddd;
        transition: 0.3s;
    }

    .otp-input:focus {
        border-color: #667eea;
        box-shadow: 0 0 8px rgba(102,126,234,0.4);
        outline: none;
    }

    .btn-verify {
        background: #667eea;
        border: none;
    }

    .btn-verify:hover {
        background: #5a67d8;
    }   
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">

    <div class="otp-box shadow text-center ">
    <h4 class="mb-2">OTP Verification</h4>
    <p class="text-muted mb-4">Enter the 4 digit code</p>

    <div class="d-flex justify-content-between mb-4">
        <asp:TextBox ID="txtOTP" runat="server" CssClass="form-control text-center otp-input px-5" placeholder="Enter OTP"></asp:TextBox>
        <%-- <input type="text" maxlength="1" class="form-control text-center otp-input">
        <input type="text" maxlength="1" class="form-control text-center otp-input">
        <input type="text" maxlength="1" class="form-control text-center otp-input">
        <input type="text" maxlength="1" class="form-control text-center otp-input">--%>
    </div>

        <asp:LinkButton ID="btnveotp" runat="server" CssClass="btn btn-verify text-white w-100" OnClick="btnveotp_Click">Verify OTP</asp:LinkButton>
    <%-- <button class="btn btn-verify text-white w-100" onclick="verifyOTP()">Verify OTP</button>--%>

    <div id="msg" class="mt-3"></div>
</div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
    
<script>
    const inputs = document.querySelectorAll(".otp-input");

    inputs.forEach((input, index) => {
        input.addEventListener("input", () => {
            if (input.value.length === 1 && index < inputs.length - 1) {
                inputs[index + 1].focus();
    }
    });

    input.addEventListener("keydown", (e) => {
        if (e.key === "Backspace" && input.value === "" && index > 0) {
            inputs[index - 1].focus();
    }
    });
    });

    function verifyOTP() {
        let otp = "";
        inputs.forEach(input => otp += input.value);

        let msg = document.getElementById("msg");

        if (otp.length === 4) {
            msg.innerHTML = "<span class='text-success'>OTP Verified Successfully!</span>";
        } else {
            msg.innerHTML = "<span class='text-danger'>Please enter complete OTP</span>";
        }
    }
</script>

</asp:Content>

