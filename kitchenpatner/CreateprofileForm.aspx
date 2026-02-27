<%@ Page Title="" Language="C#" MasterPageFile="~/kitchenpatner/KitchenpatnerPage.master" AutoEventWireup="true" CodeFile="CreateprofileForm.aspx.cs" Inherits="kitchenpatner_CreateprofileForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" runat="Server">
    <div class="card">
        <div class="card-header d-flex justify-content-between">
            <h1>EditProfile</h1>
            <!--<a href="CreateprofileList.aspx" class="btn btn-primary"><i class="fas fa-chevron-left"></i>&nbsp;Back</a>-->
        </div>
        <div class="card-body">
           
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">KitchenName</label>
                <asp:TextBox ID="txtkitchenname" CssClass="form-control" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">OwnerName</label>
                <asp:TextBox ID="txtownername" CssClass="form-control" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">KitchencontactNo</label>
                <asp:TextBox ID="txtkitchencontactno" CssClass="form-control" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">OwnercontactNo</label>
                <asp:TextBox ID="txtownercontactno" CssClass="form-control" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Address</label>
                <asp:TextBox ID="txtaddress" CssClass="form-control" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">City</label>
                <asp:DropDownList AutoPostBack="true" OnSelectedIndexChanged="Dropcityid_SelectedIndexChanged" ID="Dropcityid" CssClass="form-control" runat="server"></asp:DropDownList>
            </div>
            <div class="mb-3">
                <label for="exampleInputEmail1" class="form-label">Area</label>
                <asp:DropDownList ID="Dropareaid" CssClass="form-control" runat="server"></asp:DropDownList>
            </div>
         
            <div class="text-center">
                   
            <asp:LinkButton CssClass="btn btn-success" ID="btnUpdate" OnClick="btnUpdate_Click" runat="server">Update</asp:LinkButton>
            <button type="reset" class="btn btn-danger">Cancel</button>
       
            </div>

             </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" runat="Server">
</asp:Content>

