<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="CustomerRegistration.aspx.cs" Inherits="Admin_CustomerRegistration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>Customer Registration</h1>
     
  </div>
  <div class="card-body">
      <asp:GridView ID="GridView1" CssClass="table table-responsive" runat="server" AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand">
          <Columns>
              <asp:TemplateField HeaderText="UseId">
                  <ItemTemplate>
                      <%#Eval("UserId") %>
                  </ItemTemplate>
              </asp:TemplateField> 
               <asp:TemplateField HeaderText="UserType">
                  <ItemTemplate>
                      <%#Eval("UserType") %>
                  </ItemTemplate>
               </asp:TemplateField>
              <asp:TemplateField HeaderText="UserName">
                  <ItemTemplate>
                      <%#Eval("UserName") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="Email">
                  <ItemTemplate>
                      <%#Eval("Email") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="Mobile">
                  <ItemTemplate>
                      <%#Eval("Mobile") %>
                  </ItemTemplate>
              </asp:TemplateField>
              <asp:TemplateField HeaderText="Password">
                  <ItemTemplate>
                      <%#Eval("Password") %>
                  </ItemTemplate>
              </asp:TemplateField>
               <asp:TemplateField HeaderText="Delete">
                   <ItemTemplate>
                       <asp:LinkButton ID="btndelete" CssClass="btn btn-danger" OnClientClick="return confirm('Are you want to delete this data?')" CommandArgument='<%#Eval("UserId")%>' CommandName="Del" runat="server"><i class="fas fa-trash"></i>&nbsp;Delete</asp:LinkButton>
                   </ItemTemplate>
               </asp:TemplateField>
                <asp:TemplateField HeaderText="View">
                  <ItemTemplate>
                      <a href='Viewcustomer.aspx?uid=<%#Eval("UserId")%>' class="btn btn-primary"><i class="fas fa-eye"></i>&nbsp;View</a>
                  </ItemTemplate>
               </asp:TemplateField>
          </Columns>

      </asp:GridView>
  </div>
</div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

