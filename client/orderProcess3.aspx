<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="orderProcess3.aspx.cs" Inherits="client_orderProcess3" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    
    <div class="p-5">
      <div class="card success-card text-center p-4">
    <div class="card-body">
        <div class="success-icon mb-3">
            ✔
        </div>
        <h4 class="card-title text-success">Order Stored Successfully</h4>
        <p class="text-muted mb-2">Thank you for your purchase!</p>
       
        <div class="alert alert-success py-2">
          <span>Bill No:</span>
            <span id="lblbillNo" runat="server"></span>
        </div>

        <a href='Bill.aspx?<%=Request.QueryString["oid"] != null?"&oid="+Request.QueryString["oid"].ToString():"" %>' target="_blank" class="btn btn-success w-100 mt-3">
            View Bill
        </a>
    </div>
</div>


    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

