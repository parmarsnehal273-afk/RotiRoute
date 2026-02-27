<%@ Page Title="" Language="C#" MasterPageFile="~/client/Profile.master" AutoEventWireup="true" CodeFile="profilepage.aspx.cs" Inherits="client_profilepage" %>

<%-- Add content controls here --%>
<asp:Content runat="server" ContentPlaceHolderID="HeadContent" ID="content2">
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="ProfileContent" ID="content1">
    <div class="profile-box shadow-sm">
        <div class="section-title mb-3">
            Personal Information 
        </div>

        <div class="row mb-3">
            <div class="col-md-6">

                <asp:TextBox ID="textname" CssClass="form-control" placeholder="Full Name" runat="server"></asp:TextBox>
            </div>

        </div>



        <div class="section-title mb-2">
            Email Address 
        </div>

        <div class="row mb-3">
            <div class="col-md-6">
                <asp:TextBox ID="Txtemail" CssClass="form-control" placeholder="you@example.com" runat="server"></asp:TextBox>
            </div>
        </div>

        <div class="section-title mb-2">
            Mobile Number 
        </div>
        <div class="row mb-3">
            <div class="col-md-6">
                <asp:TextBox ID="Txtmob" CssClass="form-control" placeholder="Mobile" runat="server"></asp:TextBox>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content runat="server" ContentPlaceHolderID="JavaScriptContent" ID="content3">
</asp:Content>
