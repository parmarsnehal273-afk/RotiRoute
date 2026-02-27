<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="orderprocess1.aspx.cs" Inherits="client_orderprocess1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
     <div class="container mt-5 py-5">

        <div class="row">

               <!-- LEFT -->

     <div class="col-lg-8">

             
        <div class="container mt-0 pt-0 my-5 py-5">

            <!-- Header -->
            <div class="d-flex align-items-center mb-3">
                <i class="bi bi-arrow-left fs-4 me-2"></i>
                <h2 id="lblKitchenName" runat="server" class="fw-bold mb-3"></h2>
            </div>

            <!-- Cart Item -->
            <asp:Repeater ID="Rptcart" runat="server" OnItemCommand="repeter2_Itemcommand">
                <ItemTemplate>

                    <div class="card mb-3 cart-item">

                        <div class="card-body">
                            <div class="d-flex flex-row justify-content-between align-items-center">

                                <div class="d-flex flex-column justify-content-between text-center align-items-center">

                                    <asp:Image ID="Image1" ImageUrl='<%#Eval("FoodPhoto") %>' runat="server" />
                                    <div>
                                        <h6 class="mb-1"><%#Eval("FoodTitle") %></h6>
                                        <div class="rating mb-1">
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star"></i>
                                            <small class="text-muted ms-1">4.0 (1,092)</small>
                                        </div>
                                    </div>
                                </div>



                                <div class="d-flex flex-column justify-content-between align-items-center">

                                    <div class="out-stock">Price :₹ <%#Eval("Price") %></div>
                                    <div class="d-flex justify-content-center">
                                        <aspx:label id="lbl1">Qty</aspx:label>
                                        <asp:TextBox ID="txtqty1" type="number" min="1" MaxLength="10" Text='<%#Eval("Qty") %>' runat="server" CssClass=" form-control mx-2 w-25"></asp:TextBox>


                                    </div>
                                    <div class="out-stock" id="lbl2">Total : ₹<%#Eval("Total") %></div>
                                </div>

                            </div>

                            <hr>
                            <div class="d-flex justify-content-between text-muted">
                                <span><i class="bi bi-bookmark"></i>Save for later</span>
                                <asp:LinkButton  CommandName="updatecart" CommandArgument='<%#Eval("kitchenMenuid") %>' CssClass="btn btn-success " ID="btnupdate" runat="server">Update</asp:LinkButton>
                                <%--<span><i class="bi bi-trash"></i>Remove</span>--%>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>



            <!-- Price Summary -->

        








        </div>
  
            </div>




              

            <div class="col-lg-4">

           <div class="container mt-4">
    <div class="col-md-15 mx-auto bg-white p-4 shadow-sm">

       

        <!-- ADDRESS BOX -->
        <div class="border border-primary p-3">
            <div class="form-check">
                <%--<asp:RadioButton ID="rbAddress" runat="server" GroupName="addr" Checked="true" />--%>

                <label class="form-check-label">
                    <strong>
                        <asp:Label ID="lblName" runat="server"></asp:Label>
                    </strong> <br />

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
                    </span><br />

                 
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
                      <%--<asp:LinkButton  CssClass="btn btn-success px-5" ID="btnPlaceOrder" runat="server">Plece Order</asp:LinkButton>--%>

                        <a href='orderprocess2.aspx?<%=Request.QueryString["sid"] != null?"&sid="+Request.QueryString["sid"].ToString():"" %>' class="btn btn-success px-5">Place Order</a>


                </div>

            </div>

           
            </div>
         </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

