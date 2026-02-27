<%@ Page Title="" Language="C#" MasterPageFile="~/client/Profile.master" AutoEventWireup="true" CodeFile="Myorder.aspx.cs" Inherits="client_Myorder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ProfileContent" Runat="Server">
   <div class="container my-4 py-5">

    <!-- Header -->
    <div class="header-bar">
        <h6 class="mb-0">My Orders</h6>
    </div>

    <asp:Repeater ID="Repeater1" runat="server">
        <ItemTemplate>
    <!-- Order Row -->
    <div class="order-box">
        <div class="row align-items-center">
            <div class="col-md-2 text-center">
               <!-- <img src="https://via.placeholder.com/80" class="product-img"> -->
                <asp:Image CssClass="d-block w-100" ID="Image1" ImageUrl='<%#Eval("KitchenLogo")%>' runat="server" />
            </div>

            <div class="col-md-4">
                <div class="order-title"><%#Eval("Kitchenname") %></div>
                <div class="seller">Seller: RetailNet</div>
                <div class="price mt-1"><%#Eval("Totalamount") %></div>
            </div>

            <div class="col-md-3">
                <div style='' class="status"><%#Eval("OrderStatus").ToString()=="0" ?  "<span style='color:OrangeRed'>pending</span>" : Eval("OrderStatus").ToString()=="1" ? "<span style='color:Green'>Confirmed</span>" : Eval("OrderStatus").ToString()=="3" ? "<span style='color:Blue'>Delivered</span>" :  "<span style='color:red'>Cancelled</span>" %></div>
                <small><%#Eval("OrderDate") %></small>
            </div>
            <div class="col-md-3 text-end">
                <!--<div class="link">View Details</div> -->
              
            <a href='Bill.aspx?oid=<%#Eval("OrderId") %>'>
            View Details
        </a>
               
                <div class="link mt-1">Track Order</div>
                <div class="link mt-1">Invoice</div>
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
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScriptContent" Runat="Server">
</asp:Content>

