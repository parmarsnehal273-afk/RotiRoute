<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="DateReportList.aspx.cs" Inherits="Admin_DateReportList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <div class="container-fluid mt-4">
    <div class="main-card">

        <!-- Title -->
        <h4 class="title">Welcome to Rotiroute Management System</h4>

        <!-- Date -->
        <div class="row mb-3 justify-content-center">
            <div class="col-md-4 d-flex">
                <label class="form-label fs-5 fw-bold">Date</label>
                <asp:TextBox ID="SelectedDate" runat="server" CssClass="form-control mx-3" type="date"></asp:TextBox>
                <%-- <input type="date" class="form-control w-auto" id="SelectedDate" value="2026-01-21"  />--%>
                 <asp:LinkButton CssClass="btn btn-success mx-5" ID="btnshow" OnClick="btnshow_Click" runat="server" >Show</asp:LinkButton>
                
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
            <table class="table table-bordered text-center align-middle">
                <thead>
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
                        <td colspan="7" class="no-data">No Data.</td>
                    </tr>
                </tbody>
                <tfoot>
                    <tr class="total-row">
                        <td colspan="5" class="text-end">Total</td>
                        <td>0.00</td>
                        <td></td>
                    </tr>
                </tfoot>
            </table>
        </div>--%>

        <!-- Print Button -->
        <div class="text-center mt-4">
            <button class="btn print-btn" type="button" onclick="window.print()">
                🖨 Print
            </button>
        </div>

    </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

