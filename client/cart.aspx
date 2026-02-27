<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="cart.aspx.cs" Inherits="client_cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        .cart-item img {
            width: 70px;
            height: 70px;
            object-fit: cover;
        }

        .rating i {
            color: green;
        }

        .out-stock {
            color: red;
            font-weight: 500;
        }

        .card-summary {
            border-radius: 15px;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" runat="Server">



    <asp:Panel ID="Panel1" runat="server">
        <div class="container my-5 py-5">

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

            <div class="card card-summary p-3">
                <div class="d-flex justify-content-between mb-2">
                    <span>MRP (incl. of all taxes)</span>
                    <strong>₹<span id="lblGrandTotal" runat="server">0</span></strong>
                </div>
                <div class="d-flex justify-content-between mb-2">
                    <span>Fees</span>
                    <span class="text-success">FREE Delivery</span>
                </div>
                <div class="d-flex justify-content-between mb-2">
                    <span>Discounts</span>
                    <span class="text-success" id="lblDiscount" runat="server">₹0</span>
                </div>

                <hr>

                <div class="d-flex justify-content-between fs-5 fw-bold">
                    <span>Total Amount</span>
                    <span id="lblNetTotal" runat="server">₹0</span>
                </div>

                <div class="alert alert-success mt-3 text-center">
                    You will save <span class="text-success" id="lblDiscount2" runat="server">₹0</span> on this order
           

                </div>

                   <div class="text-center">
                  <a href="shipping.aspx" class="btn btn-success">Place order</a>
                       </div>

            </div>








        </div>
    </asp:Panel>


    <asp:Panel ID="Panel2" runat="server">
        <div class="container my-5 py-4">
            <div class="card shadow-sm">
                <div class="card-body text-center py-5">

                    <h5 class="fw-bold mb-2">Your cart is empty 🛒</h5>
                    <p class="text-muted mb-4">
                        Please login to view your saved items or continue shopping
                    </p>

                    <div class="d-flex justify-content-center gap-3">
                        <a href="/login" class="btn btn-outline-primary">Login
                        </a>
                        <a href="/shop" class="btn btn-primary">Continue Shopping
                        </a>
                    </div>

                </div>
            </div>
        </div>
    </asp:Panel>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" runat="Server">
</asp:Content>

