<%@ Page Title="" Language="C#" MasterPageFile="~/deliverypartner/delivery.master" AutoEventWireup="true" CodeFile="Orderdetails.aspx.cs" Inherits="deliverypartner_Orderdetails" %>




<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">

    <div class="container py-5">

    <div class="card main-card">

        <!-- Header -->
        <div class="header-gradient p-4 d-flex justify-content-between align-items-center">
            <div>
                <h4 class="mb-0"><i class="bi bi-receipt"></i> Order Details</h4>
                 <span>Order ID:</span>
                    <strong><span id="lblorderid" runat="server"></span></strong><br />
            </div>
           <!-- <span class="badge bg-success fs-6 px-3 py-2">Confirmed</span> -->
            <asp:LinkButton ID="btnconfirm" runat="server" OnClick="btnconfirm_Click" CssClass="badge bg-success fs-6 px-3 py-2">Confirmed</asp:LinkButton>
             <asp:LinkButton ID="btndeliver" runat="server" OnClick="btndeliver_Click" CssClass="badge bg-success fs-6 px-3 py-2">deliver</asp:LinkButton>
        </div>

        <div class="p-4">

            <!-- Customer & Order Info -->
            <div class="row mb-4">

                <div class="col-md-6">
                    <h5 class="section-title"><i class="bi bi-person-circle"></i> Customer Info</h5>
                    <div class="info-box">
                        <p><span>Name:</span><span id="lblname" runat="server"></span></p>
                        <p><span>Mobile:</span><span id="lblmobile" runat="server"></span></p>
                        <p><span>Address:</span><span id="lbladdress" runat="server"></span></p>
                        <p><span>City:</span><span id="lblcity" runat="server"></span></p>
                    </div>
                </div>

                <div class="col-md-6">
                    <h5 class="section-title"><i class="bi bi-bag-check"></i> Order Info</h5>
                    <div class="info-box">
                        <p><span>Order Type:</span><span id="lblOrdertype" runat="server"></span></p>
                        <p><span>Payment Type:</span><span id="lblpaymentType" runat="server"></span></p>
                        <p><span>Order Date:</span><span id="lbldate" runat="server"></span></p>
                        <p><span>Payment Status:</span><asp:Label ID="lblpstatus" runat="server"></asp:Label></p>
                    </div>
                </div>

            </div>

            <!-- Order Items -->
            <h5 class="section-title"><i class="bi bi-card-checklist"></i> Ordered Items</h5>

            <div class="table-responsive mb-4">
                <table class="table table-hover align-middle">
                    <thead class="table-primary">
                        <tr>
                            <th>#</th>
                            <th>Item</th>
                            <th>Qty</th>
                            <th>Price</th>
                            <th>Total</th>
                        </tr>
                    </thead>
                  <%--  <tbody>
                        <tr>
                            <td>1</td>
                            <td>Gujarati Thali</td>
                            <td>2</td>
                            <td>₹120</td>
                            <td>₹240</td>
                        </tr>
                     
                    </tbody> --%>
                     <tbody id="billItems">
                    <asp:Repeater ID="Repeater1" runat="server">
                     <ItemTemplate>
                    <tr>
                        <td><%#Container.ItemIndex+1 %></td>
                        <td><%#Eval("FoodTitle") %></td>
                        <td class="qty"><%#Eval("Qty") %></td>
                        <td class="price"><%#Eval("Price") %></td>
                        <td class="item-total"><%#Eval("Totalamount") %></td>
                    </tr>
                     </ItemTemplate>
                    </asp:Repeater>
                </tbody>
                </table>
            </div>

            <!-- Summary & Delivery -->
            <div class="row justify-content-end">

            <%--    <div class="col-md-6">
                    <h5 class="section-title"><i class="bi bi-truck"></i> Delivery Info</h5>
                    <div class="info-box">
                        <p><strong>Delivery Partner:</strong> Not Assigned</p>
                        <p><strong>Status:</strong> Pending</p>
                    </div>
                </div>--%>

                <div class="col-md-6 text-end">
                    <div class="total-box">
                       <!-- <h6>Subtotal:<span id="subTotal" runat="server">0</span></h6> -->
                        <!--<h6>Delivery Charge: ₹20</h6> -->
                        <h4 class="mt-2">Grand Total:<span id="grandTotal" runat="server">0</span></h4>
                    </div>
                </div>

            </div>

            <!-- Buttons -->
            <%--<div class="mt-4 text-center">
                <button class="btn btn-warning btn-custom me-2">
                    <i class="bi bi-person-plus"></i> Assign Partner
                </button>
                <button class="btn btn-success btn-custom me-2">
                    <i class="bi bi-check-circle"></i> Mark Delivered
                </button>
                <button class="btn btn-danger btn-custom">
                    <i class="bi bi-x-circle"></i> Cancel Order
                </button>
            </div>--%>

        </div>

    </div>

</div>


</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

