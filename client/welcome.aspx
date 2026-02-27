<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="welcome.aspx.cs" Inherits="client_welcome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" runat="Server">
    <div class="my-5 pro py-5 text-center text-uppercase">
        <h1 class="mb-3">Welcome
            <label id="lblUser" runat="server"></label>
        </h1>

        <img src="../img/profile.png" style="margin: 100px auto; width: 200px;" />
        <br />
        <br />
        <br />
        <asp:LinkButton Text="Logout" CssClass="btn btn-warning my-3" ID="lnkLogout" OnClick="lnkLogout_Click" runat="server" />
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" runat="Server">
</asp:Content>

