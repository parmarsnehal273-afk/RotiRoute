<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="SubcategoryForm.aspx.cs" Inherits="SubcategoryForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" runat="Server">
    <div class="card">
        <div class="card-header d-flex justify-content-between">
            <h1>Sub-Category</h1>
            <a href="SubcategoryList.aspx" class="btn btn-primary"><i class="fas fa-chevron-left"></i>&nbsp;Back</a>
        </div>
        <div class="card-body">

            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Category</label>
                <asp:DropDownList ID="dropcategoey" CssClass="form-control" runat="server">
                </asp:DropDownList>
                 <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="dropcategoey" ForeColor="Red" runat="server" ErrorMessage="please enter category"></asp:RequiredFieldValidator>
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Sub-Category</label>
                <asp:TextBox ID="txtsubcategory" CssClass="form-control" runat="server"></asp:TextBox>
                 <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtsubcategory" ForeColor="Red" runat="server" ErrorMessage="please enter Subcategory"></asp:RequiredFieldValidator>
                 <asp:RegularExpressionValidator ID="RegularExpressionValidator1" ControlToValidate="txtsubcategory" ValidationExpression="[A-Za-z\s]{1,50}" ForeColor="Red" runat="server" ErrorMessage="Enter subcategory in Alfabetic character between 1 to 50"></asp:RegularExpressionValidator>
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label d-block">Icon</label>
                <asp:FileUpload ID="FileUpload1" runat="server" />
                <asp:Image ImageUrl="" ID="Imgcon" runat="server" Height="100px" Width="100px" />
                 <asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload1" ></asp:RequiredFieldValidator>
                 <asp:CustomValidator ID="CustomValidator2" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload1" OnServerValidate="CustomValidator2_ServerValidate"></asp:CustomValidator>
            </div>

            <div class="mb-3">
                <label for="exampleInputPassword1" class="form-label">Status</label>
                <asp:DropDownList ID="dropstatus" CssClass="form-control" runat="server">
                     <asp:ListItem Value="" Text="---- SELECT STATUS ----"></asp:ListItem>
                    <asp:ListItem Value="1" Text="Active" />
                    <asp:ListItem Value="0" Text="Deactive" />
                </asp:DropDownList>
             <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ErrorMessage="please select Status" ControlToValidate="dropstatus" ForeColor="Red" ></asp:RequiredFieldValidator>

            </div>
            <asp:LinkButton CssClass="btn btn-success" ID="btnsave" OnClick="btnsave_Click" runat="server">Save</asp:LinkButton>
            <button type="reset" class="btn btn-danger">Cancel</button>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" runat="Server">
</asp:Content>

