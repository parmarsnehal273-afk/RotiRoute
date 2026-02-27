<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="DeliveryPartnerRegistrationList.aspx.cs" Inherits="Admin_DeliveryPartnerRegistrationList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
     <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>Delivery Partner</h1>
     
  </div>
  <div class="card-body overflow-x-auto">
      <asp:GridView ID="GridView1" CssClass="table table-responsive" runat="server" AutoGenerateColumns="False" >
          <Columns>
             
               <asp:TemplateField HeaderText="UserId">
                   <ItemTemplate>
                       <%#Eval("UserId") %>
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
               <asp:TemplateField HeaderText="CityId">
                   <ItemTemplate>
                       <%#Eval("City") %>
                   </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="Pincode">
                   <ItemTemplate>
                       <%#Eval("Pincode") %>
                   </ItemTemplate>
               </asp:TemplateField>
              <asp:TemplateField HeaderText="VehicleType">
                   <ItemTemplate>
                       <%#Eval("VehicleType") %>
                   </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="VehicleNumber">
                   <ItemTemplate>
                       <%#Eval("VehicleNumber") %>
                   </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="AadhaarNo">
                   <ItemTemplate>
                       <%#Eval("AadhaarNo") %>
                   </ItemTemplate>
               </asp:TemplateField>
              <asp:TemplateField HeaderText="LicenseNo">
                   <ItemTemplate>
                       <%#Eval("LicenseNo") %>
                   </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="View">
                  <ItemTemplate>
                      <a href='ViewDeliveryPartner.aspx?uid=<%#Eval("UserId")%>' class="btn btn-primary"><i class="fas fa-eye"></i>&nbsp;View</a>
                  </ItemTemplate>
               </asp:TemplateField>
          </Columns>

      </asp:GridView>
  </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

