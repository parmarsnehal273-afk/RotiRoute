<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="ManageBooking.aspx.cs" Inherits="Admin_ManageBooking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <div class="card">
        
     <div class="card-header d-flex justify-content-between">
    <h1>Order Booking</h1>
     
  </div>

 <div class="card-body overflow-x-auto">
      <asp:GridView ID="GridView1" CssClass="table table-responsive" runat="server" AutoGenerateColumns="false" OnRowCommand="GridView1_RowCommand" >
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
               <asp:TemplateField HeaderText="Ispaid">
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
                      <%#Eval("OrderStatus") %>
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
             
               <asp:TemplateField HeaderText="Delete">
                   <ItemTemplate>
                       <asp:LinkButton ID="btndelete" CssClass="btn btn-danger" OnClientClick="return confirm('Are you want to delete this data?')" CommandArgument='<%#Eval("OrderId")%>' CommandName="Del" runat="server"><i class="fas fa-trash"></i>&nbsp;Delete</asp:LinkButton>
                   </ItemTemplate>
               </asp:TemplateField>
                <asp:TemplateField HeaderText="View">
                  <ItemTemplate>
                      <a href='ViewOrder.aspx?oid=<%#Eval("OrderId")%>' class="btn btn-primary"><i class="fas fa-eye"></i>&nbsp;View</a>
                  </ItemTemplate>
               </asp:TemplateField>
          </Columns>
      </asp:GridView>
  </div>
        </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

