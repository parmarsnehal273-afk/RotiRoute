<%@ Page Title="" Language="C#" MasterPageFile="~/kitchenpatner/KitchenpatnerPage.master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="kitchenpatner_Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <div class="container-fluid p-4">

    <h3 class="mb-4">Dashboard</h3>

    <div class="row g-4">

        <!-- Total Customers -->
        <div class="col-md-4">
            <div class="dashboard-card bg-primary">
                <h2 id="lblCustomersCount" runat="server">1250</h2>
                <p>Total Customers</p>
                <div class="icon-box">
                    <i class="bi bi-people-fill"></i>
                </div>
            </div>
        </div>

        <!-- Total Home Chefs -->
        <div class="col-md-4">
            <div class="dashboard-card bg-success">
                <h2 id="lblchefsCount" runat="server">85</h2>
                <p>Registered Home Chefs</p>
                <div class="icon-box">
                    <i class="bi bi-person-workspace"></i>
                </div>
            </div>
        </div>

        <!-- Food Items -->
        <div class="col-md-4">
            <div class="dashboard-card bg-warning">
                <h2 id="lblfoodsCount" runat="server">210</h2>
                <p>Total Food Items</p>
                <div class="icon-box">
                    <i class="bi bi-egg-fried"></i>
                </div>
            </div>
        </div>

        <!-- New Orders -->
        <div class="col-md-4">
            <div class="dashboard-card bg-danger">
                <h2 id="lblnewOrders" runat="server">32</h2>
                <p>New Orders (Today)</p>
                <div class="icon-box">
                    <i class="bi bi-bag-plus-fill"></i>
                </div>
            </div>
        </div>

        <!-- Active Orders -->
        <div class="col-md-4">
            <div class="dashboard-card bg-info">
                <h2 id="lblactiveOrders" runat="server">118</h2>
                <p>Active Orders</p>
                <div class="icon-box">
                    <i class="bi bi-truck"></i>
                </div>
            </div>
        </div>

        <!-- Financial Orders -->
        <div class="col-md-4">
            <div class="dashboard-card bg-dark">
                <h2 id="lblfinance" runat="server">0</h2>
                <p>Financial Orders (2025–2026)</p>
                <div class="icon-box">
                    <i class="bi bi-currency-rupee"></i>
                </div>
            </div>
        </div>

    </div>
</div>

     <div class="card">
        
     <div class="card-header d-flex justify-content-between">
    <h1>Order Booking</h1>
     
  </div>

 <div class="card-body">
      <asp:GridView ID="GridView1" CssClass="table table-responsive" runat="server" AutoGenerateColumns="false" >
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
              <%-- <asp:TemplateField HeaderText="KitchenId">
                      <ItemTemplate>
                          <%#Eval("KitchenId") %>
                      </ItemTemplate>
                  </asp:TemplateField>--%>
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
          </Columns>
      </asp:GridView>
  </div>
        </div>
     <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>Payment Details</h1>
     
  </div>
  <div class="card-body">
      <asp:GridView ID="GridView2" CssClass="table table-responsive" runat="server" AutoGenerateColumns="False">
          <Columns>
              <asp:TemplateField HeaderText="PaymentId">
                  <ItemTemplate>
                      <%#Eval("PaymentId") %>
                  </ItemTemplate>
              </asp:TemplateField> 
               <asp:TemplateField HeaderText="OrderId">
                  <ItemTemplate>
                      <%#Eval("OrderId") %>
                  </ItemTemplate>
               </asp:TemplateField>
              <asp:TemplateField HeaderText="TransactionNo">
                  <ItemTemplate>
                      <%#Eval("TransactionNo") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="TransactionDate">
                  <ItemTemplate>
                      <%#Eval("TransactionDate") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="ScreenShoot">
                  <ItemTemplate>
                      <%#Eval("ScreenShoot") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="IsApproved">
                  <ItemTemplate>
                      <%#Eval("IsApproved") %>
                  </ItemTemplate>
              </asp:TemplateField>
               
          </Columns>

      </asp:GridView>
  </div>
</div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

