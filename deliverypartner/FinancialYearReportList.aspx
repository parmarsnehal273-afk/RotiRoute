<%@ Page Title="" Language="C#" MasterPageFile="~/deliverypartner/delivery.master" AutoEventWireup="true" CodeFile="FinancialYearReportList.aspx.cs" Inherits="deliverypartner_FinancialYearReportList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
     <div class="container-fluid">

    <!-- Header -->
    <h5 class="top-title">
        Welcome to Rotiroute Management System
    </h5>

    <!-- Date Filter -->
    
      <div class="row justify-content-center">
         <div class="col-md-6">
 <div class="filter-bar">
        <label class="fw-semibold">Date</label>
        <asp:DropDownList ID="dropselectedfinancial" runat="server" CssClass="form-control" type="FinancialYear"></asp:DropDownList>
        <%-- <select class="form-select w-auto">
            <option>2024-2025</option>
            <option>2025-2026</option>
            <option>2026-2027</option>
        </select>--%>
         <asp:LinkButton CssClass="btn btn-success mx-5" ID="btnshow" OnClick="btnshow_Click" runat="server">Show</asp:LinkButton>

    </div>

        </div>
          </div>
        <%-- <asp:Label runat="server" ID="label1" Text="label"></asp:Label>--%>
        
       

    <!-- Report Title -->
    <h4 class="report-title">
        Financial Year  Report
    </h4>
         <div class="card-body overflow-x-auto">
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
    <!-- Table -->
    <%-- <div class="table-responsive px-2">
        <table class="table table-bordered align-middle">
            <thead class="text-center">
                <tr>
                    <th>#</th>
                    <th>Date</th>
                    <th>ID No.</th>
                    <th>EF No.</th>
                    <th>Name</th>
                    <th>Paid Amount</th>
                    <th>Remarks</th>
                </tr>
            </thead>

            <tbody>
                <tr>
                    <td class="text-center">1</td>
                    <td>Apr 01,2025</td>
                    <td>DEP - 816</td>
                    <td>DEP - 866</td>
                    <td class="name-cell">VANKAR MANTHANKUMAR KACHARABHAI</td>
                    <td class="amount">1,500.00</td>
                    <td class="remarks">Cash</td>
                </tr>

                <tr>
                    <td class="text-center">2</td>
                    <td>Apr 02,2025</td>
                    <td>DEP - 818</td>
                    <td>DEP - 868</td>
                    <td class="name-cell">GAVARIYA KISHAN RAJUBHAI</td>
                    <td class="amount">2,000.00</td>
                    <td class="remarks">Cash</td>
                </tr>

                <tr>
                    <td class="text-center">3</td>
                    <td>Apr 03,2025</td>
                    <td>DEP - 819</td>
                    <td>DEP - 869</td>
                    <td class="name-cell">PRAJAPATI NAVNEET SHIVRAMBHAI</td>
                    <td class="amount">3,000.00</td>
                    <td class="remarks">CASH</td>
                </tr>
            </tbody>
        </table>
    </div>--%>
<!-- Print Button -->
        <div class="text-center mt-4">
            <button class="btn print-btn" type="button" onclick="window.print()">
                🖨 Print
            </button>
        </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

