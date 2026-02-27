<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="SubcategoryList.aspx.cs" Inherits="SubcategoryList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>Sub-Category</h1>
      <a href="SubcategoryForm.aspx" class="btn btn-primary"><i class="fas fa-plus"></i>&nbsp;Add</a>
  </div>
  <div class="card-body overflow-x-auto">
      <asp:GridView ID="GridView1" CssClass="table table-responsive" runat="server" AutoGenerateColumns="false" OnRowCommand="GridView1_RowCommand">
          <Columns>
              <asp:TemplateField HeaderText="SubcategoryId">
                  <ItemTemplate>
                      <%#Eval("SubCategoryId") %>
                      </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="Category">
                  <ItemTemplate>
                   <%#Eval("category") %>
                  </ItemTemplate>
              </asp:TemplateField>
                  <asp:TemplateField HeaderText="Subcategory">
                      <ItemTemplate>
                          <%#Eval("Subcategory") %>
                      </ItemTemplate>
                  </asp:TemplateField>
              <asp:TemplateField HeaderText="status">
                  <ItemTemplate>
                      <%#Eval("status") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="Edit">
                  <ItemTemplate>
                       <a class="btn btn-info" href='SubcategoryForm.aspx?sid=<%#Eval("SubCategoryId") %>'><i class="fa fa-edit"></i>&nbsp;Edit</a>
                  </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="Delete">
                   <ItemTemplate>
                       <asp:LinkButton ID="btndelete" CssClass="btn btn-danger" OnClientClick="return confirm('Are you want to delete this data?')" CommandArgument='<%#Eval("SubCategoryId")%>' CommandName="Del" runat="server"><i class="fas fa-trash"></i>&nbsp;Delete</asp:LinkButton>
                   </ItemTemplate>
               </asp:TemplateField>
          </Columns>
      </asp:GridView>
  </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

