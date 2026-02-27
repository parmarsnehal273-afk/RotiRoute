<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="ViewOrder.aspx.cs" Inherits="Admin_ViewOrder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
     <div class="container-fluid mt-4">

        <!-- Header -->
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h4>
                <i class="bi bi-receipt"></i>Order Details
            </h4>
            <div>
                <button class="btn btn-secondary btn-sm" onclick="window.print()">
                    <i class="bi bi-printer"></i>Print
                </button>
                <a href="ManageBooking.aspx" class="btn btn-dark btn-sm">
                    <i class="bi bi-arrow-left"></i>Back
                </a>
            </div>
        </div>
        <!-- Order Summary -->
        <div class="card shadow mb-3">
            <div class="card-body row">
                <div class="col-md-3">
                    <span>Order ID:</span><br />
                    <strong><span id="lblorderid" runat="server">0</span></strong>

                </div>
                <div class="col-md-3">
                    <span>Order Date:</span><br />
                    <strong><span id="lblorderdate" runat="server">0</span></strong>

                </div>
                <div class="col-md-3">
                    <span>Payment Type:</span><br />
                    
                     <strong><span id="lblpayment" runat="server" >0</span></strong>

                </div>
                <div class="col-md-3">
                     <span>Ispaid:</span><br />

                     <asp:Label runat="server" ID="lblispaid"></asp:Label>
                    

                     <%-- <strong><span id="lblispaid" runat="server" >0</span></strong>--%>
                </div>
                 <%-- <div class="col-md-3">
                  <asp:LinkButton CssClass="btn btn-primary " ID="btnApproved" OnClick="btnApproved_Click" runat="server" Visible="false">Approved</asp:LinkButton>
                </div>--%>

            </div>
        </div>

        <!-- Customer & Shipping -->
        <div class="row">
            <div class="col-md-4">
                <div class="card shadow mb-3">
                    <div class="card-header bg-dark text-white">
                        <i class="bi bi-person"></i>Customer Details
                    </div>
                    <div class="card-body">
                        <p>
                            <span>Name:</span>
                            <span id="lblname" runat="server"><strong>0</strong></span>
                        </p>
                        <p>
                            <span>Mobile:</span>
                            <span id="lblmobile" runat="server">0</span>
                        </p>
                        <p>
                            <span>Email:</span>
                            <span id="lblEmail" runat="server">0</span>
                        </p>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card shadow mb-3">
                    <div class="card-header bg-dark text-white">
                        <i class="bi bi-truck"></i>Shipping Address
                    </div>
                    <div class="card-body">
                        <p>
                            <span id="lbladdress" runat="server"></span>,<br />
                            <span id="lblcity" runat="server"></span>,<span id="lblarea" runat="server"></span><br />
                            <span id="lbladdresstype" runat="server"></span>- <span id="lblpincode" runat="server"></span>

                            <%-- 201, Shree Complex,<br>
                        Himmatnagar,<br>
                        Gujarat – 383001--%>
                        </p>
                    </div>
                </div>
            </div>
            <%-- <div class="col-md-4">
           
                  <asp:LinkButton CssClass="btn btn-primary " ID="btnApproved" OnClick="btnApproved_Click" runat="server" Visible="false">Approved</asp:LinkButton>
                
                </div>--%>

             <div class="col-md-4" id="pnlPayment" runat="server">
                <div class="card shadow mb-3">
                    <div class="card-header bg-dark text-white">
                        <i class="bi bi-person"></i>Payment Details
                    </div>
                    <div class="card-body">
                        <p>
                            <span>Transaction No:</span>
                            <span id="lbltransactionno" runat="server"><strong>0</strong></span>
                        </p>
                        <p>
                            <span>Transaction Date:</span>
                            <span id="lbltransactiondate" runat="server">0</span>
                        </p>
                        <p>
                            <span>ScreenShoot:</span>
                            <asp:Image ID="Imgscreenshoot" runat="server" Height="100px" CssClass="d-inline-block" Width="100px"  />
                          
                        </p>
                         <p>
                            <span>Mobile:</span>
                            <span id="lblMobilee" runat="server">0</span>
                        </p>
                         <p>
                            <span>Amount:</span>
                            <span id="lblamount" runat="server">0</span>
                        </p>
                      <%--  <div class="d-flex justify-content-end">
                               <asp:LinkButton CssClass="btn btn-primary " ID="btnApproved" OnClick="btnApproved_Click" runat="server" Visible="false">Approved</asp:LinkButton>
                        </div>--%>
                    </div>
                </div>
            </div>
        </div>
        <asp:Panel ID="Panel1" runat="server" Visible="false">

            <div class="card shadow mb-3">

                <div class="card-header bg-dark text-white">
                    <i class="bi bi-cart"></i>TifinOrdered Items
                </div>
                <div class="card-body table-responsive">
                    <table class="table table-bordered align-middle">
                        <thead>
                            <tr class="text-center">
                                <th>No</th>
                                <th>Item</th>
                                <th>Price</th>
                                <th>Qty</th>
                                <th>Total</th>
                            </tr>
                        </thead>
                        <tbody class="text-center">
                            <asp:Repeater ID="rpttifin" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td><%#Container.ItemIndex+1 %></td>
                                        <td><%#Eval("FoodTitle") %></td>
                                        <td><%#Eval("PricePerDay") %></td>
                                        <td><%#Eval("Qty") %></td>
                                        <td><%#Eval("Totalamount") %></td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>


            </div>

           <%--  <div class="row justify-content-end">
                <div class="col-md-4">
                    <div class="card shadow">
                        <div class="card-body">
                            <table class="table table-borderless">
                                <span>Grand Total:</span>
                               <span id="lbltotal" runat="server">0</span>
                                 <tr>
                                    <th>Subtotal:</th>
                                    <td class="text-end">₹1,250</td>
                                </tr>
                                <tr>
                                    <th>Shipping:</th>
                                    <td class="text-end">₹0</td>
                                </tr>
                                <tr>
                                    <th>Tax:</th>
                                    <td class="text-end">₹0</td>
                                </tr>
                                <tr class="border-top">
                                    <th>Grand Total:</th>
                                    <th class="text-end text-success">₹1,250</th>
                                </tr>


                            </table>

                             <div class="d-grid gap-2">
                                <asp:DropDownList ID="droporderstatus" CssClass="form-control" runat="server">
                                    <asp:ListItem Value="0">Pending</asp:ListItem>
                                    <asp:ListItem Value="1">Cofirmed</asp:ListItem>
                                    <asp:ListItem Value="2">Delivered</asp:ListItem>
                                    <asp:ListItem Value="3">Cancelled</asp:ListItem>
                                </asp:DropDownList>

                                <select class="form-select">
                                    <option>Change Status</option>
                                    <option>Pending</option>
                                    <option>Completed</option>
                                    <option>Cancelled</option>
                                </select>
                                <button class="btn btn-success">
                                    <i class="bi bi-check-circle"></i>Update Status
                                </button>
                            </div> 

                        </div>
                    </div>
                </div>
            </div>--%>
        </asp:Panel>


        <asp:Panel ID="Panel2" runat="server" Visible="false">

            <div class="card shadow mb-3">
                <div class="card-header bg-dark text-white">
                    <i class="bi bi-cart"></i>InstaOrdered Items
                </div>
                <div class="card-body table-responsive">
                    <table class="table table-bordered align-middle">
                        <thead>
                            <tr class="text-center">
                                <th>No</th>
                                <th>Item</th>
                                <th>Price</th>
                                <th>Qty</th>
                                <th>Total</th>
                            </tr>
                        </thead>
                        <tbody class="text-center">
                            <asp:Repeater ID="rptInsta" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td><%# Container.ItemIndex + 1 %></td>
                                        <td><%#Eval("FoodTitle") %></td>
                                        <td><%#Eval("Price") %></td>
                                        <td><%#Eval("Qty") %></td>
                                        <td><%#Eval("Totalamount") %></td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                            
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Price Summary -->
            <%-- <div class="row justify-content-end">
                <div class="col-md-4">
                    <div class="card shadow m-0">
                        <div class="card-body">
                            <table class="table table-borderless">
                                <tr>
                                    <th>Subtotal:</th>
                                    <td class="text-end">₹1,250</td>
                                </tr>
                                <tr>
                                    <th>Shipping:</th>
                                    <td class="text-end">₹0</td>
                                </tr>
                                <tr>
                                    <th>Tax:</th>
                                    <td class="text-end">₹0</td>
                                </tr>
                                <tr class="border-top">
                                    <th>Grand Total:</th>
                                    <th class="text-end text-success">₹1,250</th>
                                </tr>
                            </table>

                             <div class="d-grid gap-2">
                                <asp:DropDownList ID="dropstatus" CssClass="form-control" runat="server">
                                    <asp:ListItem Value="0">Pending</asp:ListItem>
                                    <asp:ListItem Value="1">Cofirmed</asp:ListItem>
                                    <asp:ListItem Value="2">Delivered</asp:ListItem>
                                    <asp:ListItem Value="3">Cancelled</asp:ListItem>
                                </asp:DropDownList>
                                
                                <button class="btn btn-success">
                                    <i class="bi bi-check-circle"></i>Update Status
                                </button>
                            </div>

                        </div>
                    </div>
                </div>
            </div>--%>
        </asp:Panel>

         <div class="row justify-content-end">
            <div class="col-md-3 d-grid gap-2">
                <div class="card shadow mb-3">
                    <div class="card-body">
                        <div class="d-flex fs-5 justify-content-between">
                             <span>Grand Total:</span>
                             <strong>₹<span id="lblgradtotal" runat="server" >0</span></strong>
                        </div>
                        
                        <div class="d-flex fs-5 justify-content-between">
                             <span>OrderStatus:</span>
                             <strong><span id="lblorderstatus" runat="server" ></span></strong>

                        </div>
                    </div>

                     <%-- <asp:DropDownList ID="dropstatus" CssClass="form-control" runat="server">
                                    <asp:ListItem Value="0">Pending</asp:ListItem>
                                    <asp:ListItem Value="1">Cofirmed</asp:ListItem>
                                    <asp:ListItem Value="2">Delivered</asp:ListItem>
                                    <asp:ListItem Value="3">Cancelled</asp:ListItem>
                                </asp:DropDownList>--%>
                               
                               
                       
                                     <%-- <button class="btn btn-success">
                                    <i class="bi bi-check-circle"></i>Update Status
                                </button>--%>
                </div>
                      </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

