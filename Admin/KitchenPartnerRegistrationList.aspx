<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="KitchenPartnerRegistrationList.aspx.cs" Inherits="Admin_KitchenPartnerRegistrationList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>Kitchen Partner</h1>
     
  </div>
  <div class="card-body overflow-x-auto">
      <asp:GridView ID="GridView1" CssClass="table table-responsive" runat="server" AutoGenerateColumns="False">
          <Columns>
             
               <asp:TemplateField HeaderText="KitchenCategoryId">
                   <ItemTemplate>
                       <%#Eval("kitchenCategory") %>
                   </ItemTemplate>
               </asp:TemplateField>
              <asp:TemplateField HeaderText="Kitchenname">
                   <ItemTemplate>
                       <%#Eval("Kitchenname") %>
                   </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="OwnerName">
                   <ItemTemplate>
                       <%#Eval("OwnerName") %>
                   </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="KitchencontactNo">
                   <ItemTemplate>
                       <%#Eval("KitchencontactNo") %>
                   </ItemTemplate>
               </asp:TemplateField>
              <asp:TemplateField HeaderText="OwnercontactNo">
                   <ItemTemplate>
                       <%#Eval("OwnercontactNo") %>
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
               <asp:TemplateField HeaderText="View">
                  <ItemTemplate>
                      <a href='ViewKitchenpartner.aspx?uid=<%#Eval("UserId")%>' class="btn btn-primary"><i class="fas fa-eye"></i>&nbsp;View</a>
                  </ItemTemplate>
               </asp:TemplateField>
          </Columns>

      </asp:GridView>
  </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

