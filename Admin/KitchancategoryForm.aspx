<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="KitchancategoryForm.aspx.cs" Inherits="Admin_KitchancategoryForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
    <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>Kitchan-Category</h1>
      <a href="KitchancategoryList.aspx" class="btn btn-primary"><i class="fas fa-chevron-left"></i>&nbsp;Back</a>
  </div>
  <div class="card-body">
    <div class="mb-3">
    <label for="exampleInputEmail1" class="form-label">KitchenCategory</label>
      <asp:TextBox ID="txtKitchencategory" CssClass="form-control" runat="server"></asp:TextBox>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtKitchencategory" ForeColor="Red" runat="server" ErrorMessage="please enter Kitchencategory"></asp:RequiredFieldValidator>
      <asp:RegularExpressionValidator ID="RegularExpressionValidator1" ControlToValidate="txtKitchencategory" ValidationExpression="[A-Za-z\s]{1,50}" ForeColor="Red" runat="server" ErrorMessage="Enter KitchenCategory in Alfabetic character between 1 to 50"></asp:RegularExpressionValidator>
  </div>
     
  <div class="mb-3">
    <label for="exampleInputPassword1" class="form-label">Status</label>
      <asp:DropDownList ID="dropstatus" CssClass="form-control" runat="server">
           <asp:ListItem Value="" Text="---- SELECT STATUS ----"></asp:ListItem>
          <asp:ListItem  Value="1" Text="Active" />
          <asp:ListItem  Value="0" Text="Deactive" />
      </asp:DropDownList>
    <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ErrorMessage="please select Status" ControlToValidate="dropstatus" ForeColor="Red" ></asp:RequiredFieldValidator>

  </div>
      
      
   <asp:LinkButton Cssclass="btn btn-success" ID="btnsave" OnClick="btnsave_Click" runat="server">Save</asp:LinkButton>
  <button type="reset" class="btn btn-danger">Cancel</button>
</div>
 </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

