<%@ Page Title="" Language="C#" MasterPageFile="~/kitchenpatner/KitchenpatnerPage.master" AutoEventWireup="true" CodeFile="AddtiffenservicesForm.aspx.cs" Inherits="kitchenpatner_AddtiffenservicesForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" runat="Server">
    <div class="card">
        <div class="card-header d-flex justify-content-between">
            <h1>AddTiffinServices</h1>
            <a href="AddtiffenservicesList.aspx" class="btn btn-primary"><i class="fas fa-chevron-left"></i>&nbsp;Back</a>
        </div>
        <div class="card-body">
            <%--<div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">KitchenId</label>
                <asp:DropDownList ID="DropkitchenId" CssClass="form-control" runat="server"></asp:DropDownList>
            </div>--%>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Food Type</label>
                <asp:DropDownList ID="Dropfoodtypeid" CssClass="form-control" runat="server"></asp:DropDownList>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="please Select FoodType" ForeColor="Red" ControlToValidate="Dropfoodtypeid"></asp:RequiredFieldValidator>

            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Category</label>
                <asp:DropDownList AutoPostBack="true" OnSelectedIndexChanged="Dropcategoryid_SelectedIndexChanged" ID="Dropcategoryid"  CssClass="form-control" runat="server"></asp:DropDownList>
               <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="please Select category" ForeColor="Red" ControlToValidate="Dropcategoryid"></asp:RequiredFieldValidator>

            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Sub Category</label>
                <asp:DropDownList ID="Dropsubcategoryid" CssClass="form-control" runat="server"></asp:DropDownList>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="please Select subcategory" ForeColor="Red" ControlToValidate="Dropsubcategoryid"></asp:RequiredFieldValidator>

            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Food Title</label>
                <asp:TextBox ID="txtfoodtitle" CssClass="form-control" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtfoodtitle" ForeColor="Red" runat="server" ErrorMessage="Please enter Foodtitle"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" ControlToValidate="txtfoodtitle" ValidationExpression="[A-Za-z\s]{1,50}" ForeColor="Red" runat="server" ErrorMessage="Enter foodtitle in Alfabatic character between 1 to 50"></asp:RegularExpressionValidator>
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label d-block">Food Photo</label>
                <asp:FileUpload ID="FileUpload5" runat="server" />
                <asp:Image ImageUrl="" ID="Imgfoodphoto" runat="server" Height="100px" Width="100px" />
                 <asp:RequiredFieldValidator ID="RequiredFieldValidator18" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload5" ></asp:RequiredFieldValidator>
                 <asp:CustomValidator ID="CustomValidator7" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload5" OnServerValidate="CustomValidator7_ServerValidate"></asp:CustomValidator>
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Price</label>
                <asp:TextBox ID="Txtprice" CssClass="form-control" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" ControlToValidate="Txtprice" ForeColor="Red" runat="server" ErrorMessage="Please enter Price"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" ControlToValidate="Txtprice" ValidationExpression="^\d+(\.\d{1,2})?$" ForeColor="Red" runat="server" ErrorMessage="Enter Price (e.g. 120 or 120.50)"></asp:RegularExpressionValidator>
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Menu Description</label>
                <asp:TextBox TextMode="MultiLine" ID="txtmenudesription" CssClass="form-control" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" ControlToValidate="txtmenudesription" ForeColor="Red" runat="server" ErrorMessage="Please enter Menudescription"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" ControlToValidate="txtmenudesription" ValidationExpression="[A-Za-z\s]{1,300}" ForeColor="Red" runat="server" ErrorMessage="Enter Menudescription in Alfabatic character between 1 to 300"></asp:RegularExpressionValidator>
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Menu Subscription</label>
                 <asp:DropDownList ID="dropsubscription" CssClass="form-control" runat="server">
                                    <asp:ListItem>---- SELECT SUBSCRIPTION ----</asp:ListItem>
                                    <asp:ListItem Value="1">Yes</asp:ListItem>
                                    <asp:ListItem Value="0">No</asp:ListItem>
                                    
                     </asp:DropDownList>
            </div>
             
            <!-- <div class="mb-3">
        <label for="exampleInputEmail1" class="form-label">Status</label>
          <asp:DropDownList ID="Dropstatus" CssClass="form-control" runat="server">
                <asp:ListItem Value="1" Text="Active" />
                    <asp:ListItem Value="0" Text="Deactive" />
          </asp:DropDownList>
      </div>-->
            <asp:LinkButton CssClass="btn btn-success" ID="btnsave" OnClick="btnsave_Click" runat="server">Save</asp:LinkButton>
            <button type="reset" class="btn btn-danger">Cancel</button>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" runat="Server">
</asp:Content>

