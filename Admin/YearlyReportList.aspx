<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="YearlyReportList.aspx.cs" Inherits="Admin_YearlyReportList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <div class="container-fluid">

    <!-- Title -->
    <h4 class="header-title">
        Welcome to Rotiroute Management System
    </h4>

    <!-- Year Filter -->
     <div class="row justify-content-center">
         <div class="col-md-6">
             <div class="filter-section d-flex">
        <label class="mx-3">year</label>
        <asp:DropDownList ID="dropSelectedYear" runat="server" CssClass="form-control" type="year"></asp:DropDownList>
        <%-- <asp:TextBox ID="SelectedYear" runat="server" CssClass="form-control" type="year"></asp:TextBox>--%>
        <%-- <input type="month" class="form-control w-auto" value="2026-01">--%>
         <asp:LinkButton CssClass="btn btn-success mx-5" ID="btnshow" OnClick="btnshow_Click" runat="server">Show</asp:LinkButton>
                
    </div>
         </div>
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
                      <a href='ViewOrder.aspx?oid=<%#Eval("OrderId")%>'' class="btn btn-primary"><i class="fas fa-eye"></i>&nbsp;View</a>
                  </ItemTemplate>
               </asp:TemplateField>
          </Columns>
      </asp:GridView>
  </div>
    <!-- Table -->
    <%-- <div class="table-responsive">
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
                    <td>Jan 01,2026 16:38 PM</td>
                    <td>DEP - 917</td>
                    <td>DEP - 1075</td>
                    <td class="name-cell">PRAJAPATI PRIYANSHUKUMAR RAKESHBHAI</td>
                    <td class="amount">2,500.00</td>
                    <td class="remark">Cash</td>
                </tr>

                <tr>
                    <td class="text-center">2</td>
                    <td>Jan 02,2026 03:05 AM</td>
                    <td>1157</td>
                    <td>1205</td>
                    <td class="name-cell">Sunilbhai Manharbhai Rathva</td>
                    <td class="amount">3,500.00</td>
                    <td class="remark">G pay</td>
                </tr>

                <tr>
                    <td class="text-center">3</td>
                    <td>Jan 02,2026 11:19 AM</td>
                    <td>DEP - 943</td>
                    <td>DEP - 1098</td>
                    <td class="name-cell">THAKARDA DIPAK BHIKHAJI</td>
                    <td class="amount">2,500.00</td>
                    <td class="remark">G pay</td>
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

