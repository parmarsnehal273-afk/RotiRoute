<%@ Page Title="" Language="C#" MasterPageFile="~/kitchenpatner/KitchenpatnerPage.master" AutoEventWireup="true" CodeFile="AddtiffenservicesList.aspx.cs" Inherits="kitchenpatner_AddtiffenservicesList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
     <div class="card">
        
     <div class="card-header d-flex justify-content-between">
    <h1>Add Tiffen Services</h1>
      <a href="AddtiffenservicesForm.aspx" class="btn btn-primary"><i class="fas fa-plus"></i>&nbsp;Add</a>
  </div>

 <div class="card-body overflow-x-auto">
      <asp:GridView ID="GridView1" CssClass="table table-responsive" runat="server" AutoGenerateColumns="false" OnRowCommand="GridView1_RowCommand">
          <Columns>
              <asp:TemplateField HeaderText="No">
                  <ItemTemplate>
                      <%# Container.DataItemIndex + 1 %>
                      </ItemTemplate>
              </asp:TemplateField>
              
                  <asp:TemplateField HeaderText="Foodtype">
                      <ItemTemplate>
                          <%#Eval("Foodtype") %>
                      </ItemTemplate>
                  </asp:TemplateField>
              <asp:TemplateField HeaderText="Category">
                  <ItemTemplate>
                      <%#Eval("category") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="subcategory">
                  <ItemTemplate>
                      <%#Eval("Subcategory") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="FoodTitle">
                  <ItemTemplate>
                      <%#Eval("FoodTitle") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="price">
                  <ItemTemplate>
                      <%#Eval("Price") %>
                  </ItemTemplate>
              </asp:TemplateField>
               <asp:TemplateField HeaderText="MenuDesription">
                  <ItemTemplate>
                      <%#Eval("MenuDescription") %>
                  </ItemTemplate>
              </asp:TemplateField>
               <asp:TemplateField HeaderText="MenuSubscription">
                  <ItemTemplate>
                      <%#Eval("MenuSubscription") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="Edit">
                  <ItemTemplate>
                       <a class="btn btn-info" href='AddtiffenservicesForm.aspx?kmid=<%#Eval("kitchenMenuid") %>'><i class="fa fa-edit"></i>&nbsp;Edit</a>
                  </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="Delete">
                   <ItemTemplate>
                       <asp:LinkButton ID="btndelete" CssClass="btn btn-danger" OnClientClick="return confirm('Are you want to delete this data?')" CommandArgument='<%#Eval("kitchenMenuid")%>' CommandName="Del" runat="server"><i class="fas fa-trash"></i>&nbsp;Delete</asp:LinkButton>
                   </ItemTemplate>
               </asp:TemplateField>
          </Columns>
      </asp:GridView>
  </div>
        </div>
         
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

