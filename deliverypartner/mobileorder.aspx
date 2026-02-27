<%@ Page Title="" Language="C#" MasterPageFile="~/deliverypartner/delivery.master" AutoEventWireup="true" CodeFile="mobileorder.aspx.cs" Inherits="deliverypartner_mobileorder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <div class="container-fluid mt-5">
    <div class="card main-card p-4">

        <!-- Title -->
        <h4 class="text-center page-title mb-4">
            Welcome to Rotiroute Management System
        </h4>

        <!-- Mobile Search -->
        <div class="row justify-content-center mb-4">
            <div class="col-md-6 d-flex align-items-sm-center">
                <label class="form-label d-inline-block mx-4 fw-semibold">Mobile Number</label>
               <!-- <input type="text" class="form-control d-inline-block w-75" placeholder="Enter Mobile Number"> -->
                <asp:TextBox ID="textmobile" runat="server" CssClass="form-control mx-3 w-75" placeholder="Enter Mobile Number"></asp:TextBox>

            </div>

            <div class="col-md-2 d-flex align-items-end">
              <!--  <button class="btn btn-search w-100">Search</button> -->
                  <asp:LinkButton CssClass="btn btn-success mx-5" ID="btnshow" OnClick="btnshow_Click" runat="server" >Search</asp:LinkButton>
            </div>
        </div>

     

        <div class="card-body overflow-x-auto">
      <asp:GridView ID="GridView1" CssClass="table table-responsive " runat="server" AutoGenerateColumns="false">
          <Columns>
              <asp:TemplateField HeaderText="OrderId">
                  <ItemTemplate>
                      <%# Eval("OrderId")%>
                      </ItemTemplate>
              </asp:TemplateField>
                  <asp:TemplateField HeaderText="BillNo">
                      <ItemTemplate>
                          <%#Eval("BillNo") %>
                      </ItemTemplate>
                  </asp:TemplateField>
               <asp:TemplateField HeaderText="MobileNo">
                      <ItemTemplate>
                          <%#Eval("Mobile") %>
                      </ItemTemplate>
                  </asp:TemplateField>
              <asp:TemplateField HeaderText="KitchenId">
                  <ItemTemplate>
                      <%#Eval("KitchenId") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="UserId">
                  <ItemTemplate>
                      <%#Eval("UserId") %>
                  </ItemTemplate>
              </asp:TemplateField>
               <asp:TemplateField HeaderText="ShippingId">
                  <ItemTemplate>
                      <%#Eval("ShippingId") %>
                  </ItemTemplate>
              </asp:TemplateField>
                <asp:TemplateField HeaderText="OrderType">
                  <ItemTemplate>
                      <%#Eval("OrderType") %>
                  </ItemTemplate>
              </asp:TemplateField>

              <asp:TemplateField HeaderText="PaymentType">
                  <ItemTemplate>
                      <%#Eval("PaymentType") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="IsPaid">
                  <ItemTemplate>
                      <%#Eval("Ispaid") %>
                  </ItemTemplate>
              </asp:TemplateField>
               <asp:TemplateField HeaderText="IsAssign">
                  <ItemTemplate>
                      <%#Eval("IsAssign") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="OrderStatus">
                  <ItemTemplate>
                      <%#Eval("OrderStatus").ToString()=="0" ?  "<span style='color:OrangeRed'>pending</span>" : Eval("OrderStatus").ToString()=="1" ? "<span style='color:Green'>Confirmed</span>" : Eval("OrderStatus").ToString()=="2" ? "<span style='color:Blue'>Delivered</span>" :  "<span style='color:red'>Cancelled</span>" %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="OrderDate">
                  <ItemTemplate>
                      <%#Eval("OrderDate") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="UpdateDate">
                  <ItemTemplate>
                      <%#Eval("UpdateDate") %>
                  </ItemTemplate>
              </asp:TemplateField>
                  <asp:TemplateField HeaderText="TotalAmount">
                  <ItemTemplate>
                      <%#Eval("totalamount") %>
                  </ItemTemplate>
              </asp:TemplateField>
          
          
             
         
                <asp:TemplateField HeaderText="View">
                  <ItemTemplate>
                      <a href='Orderdetails.aspx?oid=<%#Eval("OrderId")%>' class="btn btn-primary"><i class="fas fa-eye"></i>&nbsp;View</a>
                  </ItemTemplate>
               </asp:TemplateField>
          </Columns>
      </asp:GridView>
  </div>

        <!-- Print Button -->
        <div class="text-center mt-4">
            <button class="btn btn-print px-4" onclick="window.print()">Print</button>
        </div>

    </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

