<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="orderprocess2.aspx.cs" Inherits="client_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" runat="Server">

    <div class="container mt-5 py-5">

        <div class="row">



            <div class="col-lg-12">

                <div class="container my-4">
                    <h3 class="mb-3">Place Order</h3>

                    <!-- Tabs -->
                    <ul class="nav nav-tabs" role="tablist">
                        <li class="nav-item">
                            <button class="nav-link active" type="button" data-bs-toggle="tab" data-bs-target="#online">Online Payment</button>
                        </li>
                        <li class="nav-item">
                            <button class="nav-link" data-bs-toggle="tab" type="button" data-bs-target="#cod">Cash On Delivery</button>
                        </li>
                    </ul>

                    <div class="tab-content p-3 border bg-white">

                        <!-- ONLINE PAYMENT TAB -->
                        <div class="tab-pane fade show active" id="online">
                            <div class="payment-box">
                                <div class="row">
                                    <!-- Left -->
                                    <div class="col-md-5 text-center">
                                        <div class="qr-title ">Use QR Code<br>
                                            to pay</div>
                                        <div class="account-text mt-2">@ UECT A/c.</div>
                                        <img src="https://api.qrserver.com/v1/create-qr-code/?size=220x220&data=UECT_PAYMENT"
                                            class="img-fluid mt-3">
                                       
                                    </div>

                                    <!-- Right -->
                                    <div class="col-md-7">
                                        <div class="mb-2">
                                            <label class="label-red"> Amount :</label>
                                             <asp:TextBox ID="amount" CssClass="form-control"  runat="server"></asp:TextBox>
                                          
                                        </div>

                                      <%--  <div class="mb-2">
                                            <label class="label-red">Selected Student Total Fees To Pay :</label>
                                            <input type="number" class="form-control">
                                        </div>

                                        <div class="mb-2">
                                            <label class="label-red">Pending Fees to Pay :</label>
                                            <input type="text" class="form-control" value="0.00" readonly>
                                        </div> --%>

                                        <div class="mb-2">
                                            <label class="label-red">ScreenShoot :</label>
                                            <asp:FileUpload ID="FileUpload1" runat="server" />
                                            <asp:Image ID="Image1"  runat="server" Height="100px" Width="100px" />
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator15" ValidationGroup="upi" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload1" ></asp:RequiredFieldValidator>
                                             <asp:CustomValidator ID="CustomValidator4" runat="server" ValidationGroup="upi" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload1" OnServerValidate="CustomValidator4_ServerValidate"></asp:CustomValidator>


                                        </div>

                                        <div class="mb-2">
                                            <label class="label-red">Transaction No. / Details :</label>
                                           <asp:TextBox ID="Tno" CssClass="form-control" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ValidationGroup="upi" ControlToValidate="Tno" ForeColor="Red" runat="server" ErrorMessage="Please enter transaction no"></asp:RequiredFieldValidator>
                                               <asp:RegularExpressionValidator ID="RegularExpressionValidator2" ValidationGroup="upi" runat="server" ControlToValidate="Tno" ForeColor="Red" ValidationExpression="\d{12}" ErrorMessage="Trasaction no must be in 12 digit number"></asp:RegularExpressionValidator>

                                        </div>

                                        <div class="mb-2">
                                            <label class="label-red">Transaction Mobile No. :</label>
                                               <asp:TextBox ID="Tmbo" CssClass="form-control" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="Tmbo" ValidationGroup="upi" ForeColor="Red" runat="server" ErrorMessage="Plese enter transaction MobileNo"></asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ValidationGroup="upi" ControlToValidate="Tmbo" ForeColor="Red" ValidationExpression="\d{10}" ErrorMessage="Trasaction mobileno must be in 10 digit number"></asp:RegularExpressionValidator>

                                        </div>

                                        <div class="mb-3">
                                            <label class="label-red">Date of Transaction :</label>
                                           
                                           <asp:TextBox ID="Tdate" CssClass="form-control" runat="server" type="Date"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ValidationGroup="upi" ControlToValidate="Tdate" ForeColor="Red" ErrorMessage="please select tansaction date"></asp:RequiredFieldValidator>

                                        </div>

                                      <!--  <button class="btn btn-primary float-end" type="button" onclick="">Confirm</button> -->
                                        
                                         <div class="payment-box mt-4 col-md-12 mx-auto">
                                            <h5 class="mb-3">Online Payment</h5>



                                            <div class="mb-3">
                                                <label>Captcha</label>
                                                <div class="captcha-box mb-2" id="captchaText1"></div>
                                                <!--<input type="text" class="form-control" id="captchaInput1" placeholder="Enter Captcha"> -->
                                                <asp:TextBox ID="captchaInput1" CssClass="form-control" runat="server"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="captchaInput1" ValidationGroup="upi" ForeColor="Red" ErrorMessage="please enter captcha cod"></asp:RequiredFieldValidator>
                                            </div>

                                            <button class="btn btn-secondary" type="button" onclick="generateCapt()">Refresh Captcha</button>
                                            <!--   <button class="btn btn-success float-end" type="button" onclick="codOrder()">Place Order</button>  -->
                                              <asp:LinkButton CssClass="btn btn-primary float-end" ID="LinkButton1" runat="server" ValidationGroup="upi" OnClick="LinkButton1_Click1" OnClientClick="return CodOrder();">Confirm</asp:LinkButton>
                                            <span id="ContentPage_lbl1"></span>

                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- CASH ON DELIVERY TAB -->
                        <div class="tab-pane fade" id="cod">
                            <div class="row">
                                <div class="col-lg-6 mt-5">
                                    <div class="payment-box col-md-12 mx-auto">
                                        <h5 class="mb-3">Cash On Delivery</h5>



                                        <div class="mb-3">
                                            <label>Captcha</label>
                                            <div class="captcha-box mb-2" id="captchaText"></div>
                                           <!-- <input type="text" class="form-control" id="captchaInput" placeholder="Enter Captcha"> -->
                                            <asp:TextBox ID="captchaInput" CssClass="form-control" placeholder="Enter Captcha"  runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="captchaInput" ForeColor="Red" ValidationGroup="online" ErrorMessage="RequiredFieldValidator"></asp:RequiredFieldValidator>
                                        </div>

                                        <button class="btn btn-secondary" type="button" onclick="generateCaptcha()">Refresh Captcha</button>
                                        <!--   <button class="btn btn-success float-end" type="button" onclick="codOrder()">Place Order</button>  -->
                                            
                                        <asp:LinkButton CssClass="btn btn-success float-end" ID="btnPlaceOrder" runat="server" ValidationGroup="online" OnClick="btnPlaceOrder_Click" OnClientClick="return codOrder();">Place Order</asp:LinkButton>
                                        <asp:Label ID="lbl1" runat="server"></asp:Label>

                                    </div>
                                </div>
                                <div class="col-lg-6">

                                    <div class="container mt-4">
                                        <div class="col-md-15 mx-auto bg-white p-4 shadow-sm">



                                            <!-- ADDRESS BOX -->
                                            <div class="border border-primary p-3">
                                                <div class="form-check">
                                                    <%--<asp:RadioButton ID="rbAddress" runat="server" GroupName="addr" Checked="true" />--%>

                                                    <label class="form-check-label">
                                                        <strong>
                                                            <asp:Label ID="lblName" runat="server"></asp:Label>
                                                        </strong>
                                                        <br />

                                                        <strong>
                                                            <asp:Label ID="lbladdres" runat="server"></asp:Label>
                                                        </strong>
                                                        ,
                       
                                                        <strong>
                                                            <asp:Label ID="lblnear" runat="server"></asp:Label>
                                                        </strong>,<br />



                                                        <strong>
                                                            <asp:Label ID="lblcity" runat="server"></asp:Label>
                                                        </strong>
                                                        ,
                         
                                                        <strong>
                                                            <asp:Label ID="lblarea" runat="server"></asp:Label>
                                                        </strong>
                                                        ,
                     
                                                        <strong>
                                                            <asp:Label ID="lbllocl" runat="server"></asp:Label>
                                                        </strong>
                                                        ,<br />

                                                        <strong>
                                                            <asp:Label ID="lbladdresstype" runat="server"></asp:Label>
                                                        </strong>

                                                        -

                      

                                                        <small class="text-muted">
                                                            <asp:Label ID="lblpin" runat="server"></asp:Label>

                                                        </small>
                                                        <br />

                                                        <!--       <span class="badge bg-light text-dark ms-2"></span> -->
                                                        <span class="ms-0">
                                                            <asp:Label ID="lblPhone" runat="server"></asp:Label>
                                                        </span>
                                                        <br />


                                                    </label>
                                                </div>

                                                <div class="mt-3 text-primary fw-bold">
                                                    DELIVER HERE
           
                                                </div>
                                            </div>

                                        </div>
                                    </div>



                                    <div class="card-box p-4">

                                        <div class="price-title mb-3">Price Details</div>

                                        <div class="d-flex justify-content-between mb-2">
                                            <span>Price</span>
                                            <strong>₹<span id="lblGrandTotal" runat="server">0</span></strong>
                                        </div>

                                        <div class="d-flex justify-content-between mb-2">
                                            <span>Discount</span>
                                            <span class="text-success" id="lblDiscount" runat="server">₹0</span>
                                        </div>

                                        <hr>

                                        <div class="d-flex justify-content-between fw-bold mb-2">
                                            <span>Total Payable</span>
                                            <span id="lblNetTotal" runat="server">₹0</span>
                                        </div>

                                        <div class="text-success fw-semibold">
                                            Your Total Savings on this order <span class="text-success" id="lblDiscount2" runat="server">₹0</span>

                                        </div>

                                        <hr>

                                        <small class="text-muted">Safe and Secure Payments. Easy returns.<br>
                                            100% Authentic products.
                                        </small>

                                        <p class="mt-3 text-muted">
                                            By continuing with the order, you confirm that you are above 18 years of age,
    and you agree to the Terms of Use & Privacy Policy
                                        </p>

                                    </div>

                                    <div class="text-center mt-3">
                                        <%--  <asp:LinkButton  CssClass="btn btn-success px-5" ID="btnPlaceOrder" runat="server" OnClick="btnPlaceOrder_Click">Plece Order</asp:LinkButton> --%>

                                        <!--  <a href="orderprocess2.aspx" class="btn btn-success px-5">Plece Order</a> -->


                                    </div>

                                </div>
                            </div>

                        </div>

                    </div>
                </div>

            </div>




        </div>
    </div>


</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" runat="Server">
</asp:Content>

