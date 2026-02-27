<%@ Page Title="" Language="C#" MasterPageFile="~/kitchenpatner/KitchenpatnerPage.master" AutoEventWireup="true" CodeFile="PaymentList.aspx.cs" Inherits="kitchenpatner_PaymentList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
     <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>Payment Details</h1>
     
  </div>
  <div class="card-body overflow-x-auto">
      <asp:GridView ID="GridView1" CssClass="table table-responsive" runat="server" AutoGenerateColumns="False">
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
              <asp:TemplateField HeaderText="Mobile">
                  <ItemTemplate>
                      <%#Eval("Mobile") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="Amount">
                  <ItemTemplate>
                      <%#Eval("Amount") %>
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

