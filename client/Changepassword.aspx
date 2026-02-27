<%@ Page Title="" Language="C#" MasterPageFile="~/client/Profile.master" AutoEventWireup="true" CodeFile="Changepassword.aspx.cs" Inherits="client_Changepassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ProfileContent" Runat="Server">

    <section class="d-flex justify-content-center align-items-center m-5">
        <div class="card shadow p-4" style="max-width: 600px; width:100%;">
            <h2 class="text-center mb-4">Change Password</h2>
                <div class="mb-3">
                    <label class="form-label">Old Password</label>
                 <asp:TextBox ID="txtoldpass" CssClass="form-control" placeholder="Enter your old Password" runat="server"></asp:TextBox>
                 </div>
            <div class="mb-3">
                    <label class="form-label">New Password</label>
                 <asp:TextBox ID="txtnewpass" CssClass="form-control" placeholder="Enter your New Password" runat="server"></asp:TextBox>
                 </div>
            <div class="mb-3">
                    <label class="form-label">Confirm Password</label>
                 <asp:TextBox ID="txtconfirmpass" CssClass="form-control" placeholder="Enter your confirm Password" runat="server"></asp:TextBox>
                 </div>
             <asp:LinkButton CssClass="btn btn-primary" ID="btnchangepas" OnClick="btnchangepas_Click" runat="server">Change Password</asp:LinkButton>
            </div>
        </section>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScriptContent" Runat="Server">
</asp:Content>

