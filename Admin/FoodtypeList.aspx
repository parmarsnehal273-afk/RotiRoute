<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="FoodtypeList.aspx.cs" Inherits="Admin_FoodtypeList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>FoodType</h1>
      <a href="FoodtypeForm.aspx" class="btn btn-primary"><i class="fas fa-plus"></i>&nbsp;Add</a>
  </div>
  <div class="card-body overflow-x-auto">
   <asp:GridView ID="GridView1" CssClass="table table-responsive" runat="server" AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand">
          <Columns>
              <asp:TemplateField HeaderText="FoodTypeID">
                  <ItemTemplate>
                      <%#Eval("Foodtypeid") %>
                  </ItemTemplate>
              </asp:TemplateField>
               <asp:TemplateField HeaderText="FoodType">
                  <ItemTemplate>
                      <%#Eval("Foodtype") %>
                  </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="Status">
                   <ItemTemplate>
                       <%#Eval("Status") %>
                   </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="Edit">
                  <ItemTemplate>
                       <a class="btn btn-info" href='FoodtypeForm.aspx?fid=<%#Eval("Foodtypeid") %>'><i class="fa fa-edit"></i>&nbsp;Edit</a>
                  </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="Delete">
                   <ItemTemplate>
                       <asp:LinkButton ID="btndelete" CssClass="btn btn-danger" OnClientClick="return confirm('Are you want to delete this data?')" CommandArgument='<%#Eval("Foodtypeid")%>' CommandName="Del" runat="server"><i class="fas fa-trash"></i>&nbsp;Delete</asp:LinkButton>
                   </ItemTemplate>
               </asp:TemplateField>
          </Columns>

      </asp:GridView>
  </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

