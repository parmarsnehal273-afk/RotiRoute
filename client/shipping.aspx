<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="shipping.aspx.cs" Inherits="client_shipping" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" runat="Server">

    <div class="container mt-5 py-5">

        <div class="row">

            <!-- LEFT -->

         

            <div class="col-lg-8">

                <asp:Panel ID="Panel1" runat="server">

                    <asp:Repeater ID="Repeater2" runat="server" OnItemCommand="Repeater2_ItemCommand">
                        <ItemTemplate>

                    <!-- LOGIN -->
                    <div class="card-box mb-3">
                        <div class="step-title d-flex justify-content-between">
                            <div>
                                1 <strong>LOGIN</strong> ✔<br>
                              <!--  <small>Bansi Patel +918000043020</small> -->
                                 <small><%#Eval("FullName")%> +91<%#Eval("MobileNo")%></small>
                            </div>
                            <a href="#" class="text-primary text-decoration-none">CHANGE</a>
                        </div>
                    </div>

                    <!-- DELIVERY ADDRESS -->
                    <div class="card-box mb-3">
                        <div class="step-title step-active">
                            2 DELIVERY ADDRESS
                        </div>

                        <!-- SELECTED ADDRESS -->
                        <div class="p-4 address-selected">
                            <div class="d-flex justify-content-between align-items-start">
                                <div>
                                    <input type="radio" checked>
                                    <strong class="ms-2"><%#Eval("FullName")%></strong>
                                    <span class="badge badge-type ms-2"><%#Eval("AddressType")%></span>
                                    <strong class="ms-2"><%#Eval("MobileNo")%></strong>

                                    <p class="mt-2 mb-2 px-3">
                                   <!--     navi patel vasahat hanuman nagar, Vaktapur, HIMMATNAGAR,
                    Sabar Kantha District,<br>-->
                                        <%#Eval("Address")%>
                                       <!-- Gujarat --> - <strong><%#Eval("Pincode")%></strong>
                                    </p>

                                    <button class="btn deliver-btn">DELIVER HERE</button>
                                </div>

                                <div class="edit-delete text-center">
                                    <div class="mb-3">
                                                 <a href='shipping.aspx?sid=<%#Eval("ShippingId") %>' class="btn btn-primary">EDIT</a>
                             
             <asp:LinkButton CommandName="del" CommandArgument='<%#Eval("ShippingId") %>'  CssClass="btn btn-danger mx-3" ID="btnadd" runat="server" >DELETE </asp:LinkButton>

                                    </div>
                             <a href='orderprocess1.aspx?sid=<%#Eval("ShippingId") %>' class="btn btn-primary">Next process</a>

                                 
                                </div>
                            </div>
                        </div>

                        <hr class="m-0">

                     <%--    OTHER ADDRESS 
                        <div class="p-4">
                            <input type="radio">
                            <strong class="ms-2">Patel Kirankumar</strong>
                            <span class="badge badge-type ms-2">WORK</span>
                            <strong class="ms-2">8200512429</strong>

                            <p class="mt-2 mb-0">
                                Aadi aluminum section, New durga bazar, Himmatnagar,
            Gujarat - <strong>383001</strong>
                            </p>
                        </div> 

                       <hr class="m-0">

                       <div class="p-3 text-primary fw-semibold">
                            + Add a new address
                        </div> --%>
                    </div>
                        </ItemTemplate>
                        </asp:Repeater>

<%--                    <div class="card-box">
                        <div class="step-title">
                            3 ORDER SUMMARY
                        </div>
                    </div> --%>
                </asp:Panel>

              
    <asp:Panel ID="Panel2" runat="server" >
        <div class="container mt-3">
            <div class="row">

                <!-- LEFT SECTION -->
                <div class="col-lg-8">

                    <!-- LOGIN -->
                    <div class="step-header mb-2">
                        ✔ LOGIN
                    <br>
                        <small>Bansi Patel +918000043020</small>
                    </div>

                    <!-- DELIVERY ADDRESS -->
                    <div class="step-header step-active mb-2">
                        2 DELIVERY ADDRESS
                    </div>

                    <div class="address-box">

                        <button class="btn btn-outline-primary btn-sm mb-3">
                            📍 Use my current location
                        </button>


                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Full Name</label>
                                <asp:TextBox ID="textname" CssClass="form-control" placeholder="Full Name" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="textname" ForeColor="Red" runat="server" ErrorMessage="Please enter your name"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" ControlToValidate="textname" ValidationExpression="[A-Za-z\s]{1,50}" ForeColor="Red" runat="server" ErrorMessage="Enter name in Alfabatic character between 1 to 50"></asp:RegularExpressionValidator>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Mobile number</label>
                                <asp:TextBox ID="textmobile" CssClass="form-control" placeholder="mobile number" runat="server"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Alternate MobileNo</label>
                                <asp:TextBox ID="Textalter" CssClass="form-control" placeholder="Alternate MobileNo" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ForeColor="Red" ControlToValidate="Textalter" ErrorMessage="please enter Alternate MobileNo"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" ControlToValidate="Textalter" ForeColor="Red" ValidationExpression="\d{10}" runat="server" ErrorMessage="Alternate MobileNo must be 10 digit"></asp:RegularExpressionValidator>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Pincode</label>
                                <asp:TextBox ID="Pincode" CssClass="form-control" placeholder="Pincode" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="Pincode" ForeColor="Red" runat="server" ErrorMessage="please enter Pincode."></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator3" ControlToValidate="Pincode" ValidationExpression="\d{6}" ForeColor="Red" runat="server" ErrorMessage="Pincode must be in 6 digit number"></asp:RegularExpressionValidator>

                            </div>

                            <div class="col-12">
                                <label class="form-label">Address</label>
                                <asp:TextBox ID="TextAddress" CssClass="form-control" placeholder="Address" runat="server"></asp:TextBox>
                              <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="please enter Address" ForeColor="Red" ControlToValidate="TextAddress"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" ErrorMessage="Address minimum 10 Character" ForeColor="Red" ControlToValidate="TextAddress" ValidationExpression="^.{10,300}$"></asp:RegularExpressionValidator>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">City</label>
                                <asp:DropDownList ID="dropcity" AutoPostBack="true" OnSelectedIndexChanged="dropcity_SelectedIndexChanged" CssClass="form-control" placeholder="City" runat="server"></asp:DropDownList>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="dropcity" ForeColor="Red" runat="server" ErrorMessage="Please select city"></asp:RequiredFieldValidator>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Area</label>
                                <asp:DropDownList ID="dropArea" CssClass="form-control" placeholder="AreaId" runat="server"></asp:DropDownList>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" ControlToValidate="dropArea" ForeColor="Red" runat="server" ErrorMessage="Please select area"></asp:RequiredFieldValidator>
                            </div>


                            <div class="col-md-6">
                                <label class="form-label">Locality</label>
                                <asp:TextBox ID="Textloc" CssClass="form-control" placeholder="Locality" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" ControlToValidate="Textloc" ForeColor="Red" runat="server" ErrorMessage="Please enter locality"></asp:RequiredFieldValidator>
                            </div>


                            <div class="col-md-6">
                                <label class="form-label">NearLandMark</label>
                                <asp:TextBox ID="Textnear" CssClass="form-control" placeholder="NearLandMark" runat="server"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator8" ControlToValidate="Textnear" ForeColor="Red" runat="server" ErrorMessage="Please enter nearlandmark"></asp:RequiredFieldValidator>
                            </div>


                            <div class="col-md-12">
                                <label class="form-label">Address Type</label>
                                <asp:DropDownList ID="DropAddrestype" CssClass="form-control" placeholder="Addresstype" runat="server">
                                      <asp:ListItem Text="--- Select Addresstype ---"> </asp:ListItem>
                                    <asp:ListItem Value="Home" Text="Home"></asp:ListItem>
                                    <asp:ListItem Value="Office" Text="Office"></asp:ListItem>
                                </asp:DropDownList>
                              

                            </div>

                            <div class="col-md-12 text-center mb-5">

                                <asp:LinkButton CssClass="btn btn-primary" runat="server" ID="btnsave" OnClick="btnsave_Click">Save</asp:LinkButton>


                                    
                               
                                <asp:Button ID="btnreset" CssClass="btn btn-danger" runat="server" text="Reset" OnClick="btnreset_Click" />
                             

                               
                               
                                
                            </div>



                        </div>






                    </div>

                    <!-- ORDER SUMMARY -->

                </div>

                <!-- RIGHT SECTION -->
                <%-- <div class="col-lg-4">
            <div class="price-box">
                <div class="price-title">Price Details</div>

                <div class="d-flex justify-content-between mb-2">
                    <span>Price (2 items)</span>
                    <span>₹6,194</span>
                </div>

                <div class="d-flex justify-content-between mb-2">
                    <span>Protect Promise Fee</span>
                    <span>₹26</span>
                </div>

                <hr>

                <div class="d-flex justify-content-between fw-bold mb-2">
                    <span>Total Payable</span>
                    <span>₹3,224</span>
                </div>

                <div class="text-success fw-semibold">
                    Your Total Savings on this order ₹2,970
                </div>

                <hr>

                <small class="text-muted">
                    Safe and Secure Payments. Easy returns.<br>
                    100% Authentic products.
                </small>
            </div>
        </div>--%>
            </div>
        </div>
    </asp:Panel>

            </div>
                


            <!-- RIGHT -->

            <div class="col-lg-4">

                <div class="card mb-3 cart-item">

                    <div class="card-body">
                        <asp:Repeater ID="Repeater1" runat="server">
                            <ItemTemplate>
                                <div class="d-flex flex-row justify-content-between align-items-center">

                                    <div class="d-flex flex-column justify-content-between text-center align-items-center">


                                        <div>
                                            <h6 class="mb-1"><%#Eval("FoodTitle") %></h6>

                                        </div>
                                    </div>



                                    <div class="d-flex flex-row justify-content-between align-items-center ">

                                        <div class="out-stock">Price :₹ <%#Eval("Price") %></div>
                                        <label class="form-label mx-3 my-0">Qty  :<%#Eval("Qty") %></label>
                                        <div class="out-stock" id="lbl2">Total : ₹<%#Eval("Total") %></div>

                                    </div>
                                    <!--    <asp:TextBox ID="txtqty1" type="number" min="1" MaxLength="10" Text="" runat="server" CssClass=" form-control p-1 mx-2" Style="height: 30px; width: 100px;"></asp:TextBox> -->




                                </div>

                                <hr>
                                <!--    <div class="d-flex justify-content-between text-muted">
                            <span><i class="bi bi-bookmark"></i>Save for later</span>
                            <asp:LinkButton CommandName="updatecart" CommandArgument='<%#Eval("KitchenId") %>' CssClass="btn btn-success " ID="btnupdate" runat="server">Update</asp:LinkButton>
                            <%--<span><i class="bi bi-trash"></i>Remove</span>--%>
                        </div> --->
                            </ItemTemplate>
                        </asp:Repeater>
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
            </div>

        </div>
    </div>

    <%-- cart --%>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" runat="Server">
</asp:Content>

