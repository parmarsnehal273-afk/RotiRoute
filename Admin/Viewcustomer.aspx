<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="Viewcustomer.aspx.cs" Inherits="Admin_Viewcustomer" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
     <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>Customer Registration</h1>
  </div>
  <div class="card-body overflow-x-auto">
    
   <div class="row">
                <div class="col-12">
                    <div class="mb-3">
                        <label class="form-label">Full Name</label>
                        <asp:TextBox ID="Txtfullname" CssClass="form-control" placeholder="Enter your Full Name" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                     <div class="mb-12">
                        <label class="form-label">Email</label>
                        <asp:TextBox ID="txtemail" CssClass="form-control" placeholder="you@example.com" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                    
                    <div class="mb-12">
                        <label class="form-label">Mobile</label>
                        <asp:TextBox ID="txtmobile" CssClass="form-control" placeholder="Enter your Mobile" runat="server" Enabled="false"></asp:TextBox>
                    </div>

                </div>
               
                
            </div>
           
      <div class="d-flex justify-content-center">
      
         <asp:LinkButton CssClass="btn btn-danger mb-5 mt-5" ID="btndeaactive" runat="server" OnClick="btndeaactive_Click">Deaactive</asp:LinkButton>
       
     <%-- <button type="reset" class="btn btn-danger">Verify</button>--%>
   </div>
</div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

