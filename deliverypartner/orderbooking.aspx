<%@ Page Title="" Language="C#" MasterPageFile="~/deliverypartner/delivery.master" AutoEventWireup="true" CodeFile="orderbooking.aspx.cs" Inherits="deliverypartner_orderbooking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
       <div class="card">
        
     <div class="card-header d-flex justify-content-between">
    <h1>Order Booking</h1>
     
  </div>

 <div class="card-body overflow-x-auto">
      <asp:GridView ID="GridView1" CssClass="table table-responsive " runat="server" AutoGenerateColumns="false" OnRowCommand="GridView1_RowCommand" >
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
              <asp:TemplateField HeaderText="UserName">
                  <ItemTemplate>
                      <%#Eval("UserName") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="Address">
                  <ItemTemplate>
                      <%#Eval("Address") %>
                  </ItemTemplate>
              </asp:TemplateField>
               <asp:TemplateField HeaderText="City">
                  <ItemTemplate>
                      <%#Eval("City") %>
                  </ItemTemplate>
              </asp:TemplateField>
                <asp:TemplateField HeaderText="Area">
                  <ItemTemplate>
                      <%#Eval("Area") %>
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
               <asp:TemplateField HeaderText="Ispaid">
                  <ItemTemplate>
                      <%#Eval("Ispaid") %>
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
          
             
         
                <asp:TemplateField HeaderText="View">
                  <ItemTemplate>
                      <a href='Orderdetails.aspx?oid=<%#Eval("OrderId")%>' class="btn btn-primary"><i class="fas fa-eye"></i>&nbsp;View</a>
                  </ItemTemplate>
               </asp:TemplateField>
          </Columns>
      </asp:GridView>
  </div>
        </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

