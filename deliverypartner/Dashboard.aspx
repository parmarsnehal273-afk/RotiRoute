<%@ Page Title="" Language="C#" MasterPageFile="~/deliverypartner/delivery.master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="deliverypartner_Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
     <div class="container-fluid p-4">

    <h3 class="mb-4">Dashboard</h3>

    <div class="row g-4">

      
        <!-- New Orders -->
        <div class="col-md-4">
            <div class="dashboard-card bg-danger">
                <h2 id="lbldateOrders" runat="server">32</h2>
                <p>Todayconfirm order (Today)</p>
                <div class="icon-box">
                    <i class="bi bi-bag-plus-fill"></i>
                </div>
            </div>
        </div>

        <!-- Active Orders -->
        <div class="col-md-4">
            <div class="dashboard-card bg-info">
                <h2 id="lblDeliverOrders" runat="server">118</h2>
                <p>TodayDeliver Orders</p>
                <div class="icon-box">
                    <i class="bi bi-truck"></i>
                </div>
            </div>
        </div>

        <!-- Financial Orders -->
        <div class="col-md-4">
            <div class="dashboard-card bg-dark">
                <h2 id="lblpayment" runat="server">0</h2>
                <p>TodayPayment Orders</p>
                <div class="icon-box">
                    <i class="bi bi-currency-rupee"></i>
                </div>
            </div>
        </div>


            <div class="col-md-4">
            <div class="dashboard-card bg-info">
                <h2 id="lblWeekconfirm" runat="server">118</h2>
                <p>weekconfirm Orders</p>
                <div class="icon-box">
                    <i class="bi bi-bag-plus-fill"></i>
                </div>
            </div>
        </div>

            <div class="col-md-4">
            <div class="dashboard-card bg-danger">
                <h2 id="lblweekdeliver" runat="server">32</h2>
                <p>weekdeliver order (Today)</p>
                <div class="icon-box">
                    <i class="bi bi-truck"></i>
                </div>
            </div>
        </div>


            <div class="col-md-4">
            <div class="dashboard-card bg-success">
                <h2 id="lblweekpayment" runat="server">85</h2>
                <p>weekPayment order</p>
                <div class="icon-box">
                    <i class="bi bi-currency-rupee"></i>
                </div>
            </div>
        </div>


          <!-- Total Customers -->
        <div class="col-md-4">
            <div class="dashboard-card bg-primary">
                <h2 id="lblmonthconfirm" runat="server">1250</h2>
                <p>Monthconfirm order</p>
                <div class="icon-box">
                    <i class="bi bi-bag-plus-fill"></i>
                </div>
            </div>
        </div>

        <!-- Total Home Chefs -->
        <div class="col-md-4">
            <div class="dashboard-card bg-success">
                <h2 id="lblmonthdeliver" runat="server">85</h2>
                <p>Monthdeliver order</p>
                <div class="icon-box">
                    <i class="bi bi-truck"></i>
                </div>
            </div>
        </div>

        <!-- Food Items -->
        <div class="col-md-4">
            <div class="dashboard-card bg-warning">
                <h2 id="lblmonthpayment" runat="server">210</h2>
                <p>Monthpayment order</p>
                <div class="icon-box">
                    <i class="bi bi-currency-rupee"></i>
                </div>
            </div>
        </div>

        

         <div class="col-md-4">
            <div class="dashboard-card bg-warning">
                <h2 id="lblFinancialconfirm" runat="server">210</h2>
                <p>Financialconfirm order</p>
                <div class="icon-box">
                    <i class="bi bi-bag-plus-fill"></i>
                </div>
            </div>
        </div>

          <div class="col-md-4">
            <div class="dashboard-card bg-info">
                <h2 id="lblFinancialdeliver" runat="server">118</h2>
                <p>Financialdeliver Orders</p>
                <div class="icon-box">
                    <i class="bi bi-truck"></i>
                </div>
            </div>
        </div>

          <div class="col-md-4">
            <div class="dashboard-card bg-danger">
                <h2 id="lblFinancialpayment" runat="server">32</h2>
                <p>Financialpayment order (Today)</p>
                <div class="icon-box">
                    <i class="bi bi-currency-rupee"></i>
                </div>
            </div>
        </div>





    </div>
</div>

     <div class="card">
        
     <div class="card-header d-flex justify-content-between">
    <h1>Order Details</h1>
     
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
          </Columns>
      </asp:GridView>
  </div>
        </div>
     <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>Order Details</h1>
     
  </div>
  <div class="card-body">
      <asp:GridView ID="GridView2" CssClass="table table-responsive" runat="server" AutoGenerateColumns="False">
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
          </Columns>

      </asp:GridView>
  </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

