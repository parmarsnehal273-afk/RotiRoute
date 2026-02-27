<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="registersucessfully.aspx.cs" Inherits="client_registersucessfully" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <div class="container py-5 my-5">

    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-6">

            <div class="status-box text-center">

                <div class="success-icon mb-3">
                    ✔
                </div>

                <h2 class="text-success fw-bold">
                    Registration Successful!
                </h2>

                <p class="mt-3 fs-5">
                    Thank you for registering as a Delivery Partner.
                </p>

                <div class="alert alert-warning mt-4">
                    <strong>Your account is currently under review.</strong><br>
                    It will be activated within <b>72 hours</b> after verification.
                </div>

                <div class="mt-4 text-start">

                    <h5 class="fw-bold mb-3">Important Information</h5>

                    <ul class="list-group mb-4">
                        <li class="list-group-item">
                            ✔ Our team will verify your submitted documents
                        </li>
                        <li class="list-group-item">
                            ✔ You will receive SMS/Email confirmation once activated
                        </li>
                        <li class="list-group-item">
                            ✔ Do not create multiple accounts
                        </li>
                    </ul>

                    <h5 class="fw-bold mb-2">Terms & Conditions</h5>

                    <div class="border rounded p-3 bg-light" style="max-height:180px; overflow-y:auto;">

                        <p>
                            • You must provide valid and accurate information.<br>
                            • Any false data may lead to account rejection.<br>
                            • Activation depends on successful verification.<br>
                            • Company holds rights to approve or reject applications.<br>
                            • Delivery partners must follow service guidelines.<br>
                        </p>

                    </div>

                </div>

                <button class="btn btn-primary mt-4 w-100">
                    Go to Home Page
                </button>

            </div>

        </div>
    </div>

</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

