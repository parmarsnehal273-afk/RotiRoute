<%@ Page Title="" Language="C#" MasterPageFile="~/kitchenpatner/KitchenpatnerPage.master" AutoEventWireup="true" CodeFile="AdddailymenuForm.aspx.cs" Inherits="kitchenpatner_AdddailymenuForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" runat="Server">
    <div class="card">
        <div class="card-header d-flex justify-content-between">
            <h1>Add Daily Menu</h1>
            <a href="AdddailymenuList.aspx" class="btn btn-primary"><i class="fas fa-chevron-left"></i>&nbsp;Back</a>
        </div>
        <div class="card-body">
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Kitchen Menu</label>
                <asp:DropDownList ID="DropkitchenmenuId" CssClass="form-control" runat="server"></asp:DropDownList>
                 <asp:RequiredFieldValidator ID="RequiredFieldValidator10" ControlToValidate="DropkitchenmenuId" ForeColor="Red" runat="server" ErrorMessage="Please select KItchen"></asp:RequiredFieldValidator>
                 
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Daily Menu Description</label>
                <asp:TextBox TextMode="MultiLine" ID="txtmenudescription" CssClass="form-control" runat="server"></asp:TextBox>
                 <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtmenudescription" ForeColor="Red" runat="server" ErrorMessage="Please enter Daily Menu Description"></asp:RequiredFieldValidator>
                 <asp:RegularExpressionValidator ID="RegularExpressionValidator1" ControlToValidate="txtmenudescription" ValidationExpression="[A-Za-z\s]{1,200}" ForeColor="Red" runat="server" ErrorMessage="Enter Ownername in Alfabatic character between 1 to 200"></asp:RegularExpressionValidator>
            </div>
            <div class="mb-3">
                <label for="exampleInputMenuDate" class="form-label">Menu Date</label>
                <asp:TextBox ID="txtmenudate" CssClass="form-control" runat="server" type="Date"></asp:TextBox>
            </div>

            <asp:LinkButton CssClass="btn btn-success" ID="btnsave" OnClick="btnsave_Click" runat="server">Save</asp:LinkButton>
            <button type="reset" class="btn btn-danger">Cancel</button>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" runat="Server">
</asp:Content>

