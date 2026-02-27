<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="showorders.aspx.cs" Inherits="client_showorders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" runat="Server">

    <div class="container my-4 py-5">
            
        <!-- Header -->
        <div class="header-bar">
            <h6 class="mb-0">My Orders</h6>
        </div>

        <asp:Repeater ID="Repeater1" runat="server" OnItemCommand="Repeater1_ItemCommand" OnItemDataBound="Repeater1_ItemDataBound">
            <ItemTemplate>
                <!-- Order Row -->
                <div class="order-box">
                    <div class="row align-items-center">
                        <div class="col-md-2 text-center">
                            <!-- <img src="https://via.placeholder.com/80" class="product-img"> -->
                            <asp:Image CssClass="d-block w-100" ID="Image1" ImageUrl='<%#Eval("KitchenLogo")%>' runat="server" />
                        </div>

                        <div class="col-md-5">
                            <div class="order-title"><%#Eval("Kitchenname") %></div>
                            <div class="seller">Seller: RetailNet</div>
                            <div class="price mt-1"><%#Eval("totalamount") %></div>
                        </div>

                        <div class="col-md-3">
                            <div style='' class="status"><%#Eval("OrderStatus").ToString()=="0" ?  "<span style='color:OrangeRed'>pending</span>" : Eval("OrderStatus").ToString()=="1" ? "<span style='color:Green'>Confirmed</span>" : Eval("OrderStatus").ToString()=="3" ? "<span style='color:Blue'>Delivered</span>" :  "<span style='color:red'>Cancelled</span>" %></div>
                            <small><%#Eval("OrderDate") %></small>
                        </div>
                        <div class="col-md-2 text-end">
                            <!--<div class="link">View Details</div> -->

                            <a class="d-block btn btn-primary my-3" href='Bill.aspx?oid=<%#Eval("OrderId") %>'>View Details
                            </a>

                            <asp:LinkButton CommandName="ListItemType" CommandArgument='<%#Eval("OrderId") %>' CssClass="btn btn-danger d-block" ID="btnupdate" runat="server">Cancel order</asp:LinkButton>

                        </div>






                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <!-- Another Order 
    <div class="order-box">
        <div class="row align-items-center">
            <div class="col-md-1 text-center">
                <img src="https://via.placeholder.com/80" class="product-img">
            </div>

            <div class="col-md-5">
                <div class="order-title">HP 15 Notebook (i5, 8GB RAM)</div>
                <div class="seller">Seller: WS Retail</div>
                <div class="price mt-1">₹49,990</div>
            </div>

            <div class="col-md-3">
                <div class="status text-warning">Cancelled</div>
                <small>on 02 Jan 2017</small>
            </div>

            <div class="col-md-3 text-end">
                <div class="link">View Details</div>
            </div>
        </div>
    </div>-->

    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" runat="Server">
</asp:Content>

