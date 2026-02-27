<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="CategoryList.aspx.cs" Inherits="Admin_CategoryList" Debug="true"%>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>Category</h1>
      <a href="CategoryFormaspx.aspx" class="btn btn-primary"> <i class="fas fa-plus"></i>&nbsp;Add</a>
  </div>
  <div class="card-body overflow-x-auto">
      <asp:GridView ID="GridView1" CssClass="table table-responsive" runat="server" AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand">
          <Columns>
              <asp:TemplateField HeaderText="CategoryID">
                  <ItemTemplate>
                      <%#Eval("CategoryId") %>
                  </ItemTemplate>
              </asp:TemplateField> 
               <asp:TemplateField HeaderText="Category">
                  <ItemTemplate>
                      <%#Eval("category") %>
                  </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="Status">
                   <ItemTemplate>
                       <%#Eval("Status") %>
                   </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="Edit">
                  <ItemTemplate>
                       <a class="btn btn-info" href='CategoryFormaspx.aspx?cid=<%#Eval("CategoryId") %>'><i class="fa fa-edit"></i>&nbsp;Edit</a>
                  </ItemTemplate>
               </asp:TemplateField>
               <asp:TemplateField HeaderText="Delete">
                   <ItemTemplate>
                       <asp:LinkButton ID="btndelete" CssClass="btn btn-danger" OnClientClick="return confirm('Are you want to delete this data?')" CommandArgument='<%#Eval("CategoryId")%>' CommandName="Del" runat="server"><i class="fas fa-trash"></i>&nbsp;Delete</asp:LinkButton>
                   </ItemTemplate>
               </asp:TemplateField>
          </Columns>

      </asp:GridView>
  </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

