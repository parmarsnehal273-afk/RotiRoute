<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="ViewDeliveryPartner.aspx.cs" Inherits="Admin_ViewDeliveryPartner" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
     <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>Delivery Partner Registration</h1>
  </div>
  <div class="card-body overflow-x-auto">
    
   <div class="row">
                <div class="col-6">
                    <div class="mb-3">
                        <label class="form-label">Full Name</label>
                        <asp:TextBox ID="Txtfullname" CssClass="form-control" placeholder="Enter your Full Name" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">City</label>
                        <asp:DropDownList AutoPostBack="true" ID="Dropcityid" CssClass="form-control" runat="server" Enabled="false"></asp:DropDownList>
                    </div>
                     <div class="mb-3">
                        <label class="form-label">Email</label>
                        <asp:TextBox ID="txtemail" CssClass="form-control" placeholder="you@example.com" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">VehicleType</label>
                        <asp:DropDownList ID="DropVehicletype" CssClass="form-control" runat="server" Enabled="false">
                             <asp:ListItem Value="" Text="---- SELECT VEHICLETYPE ----"></asp:ListItem>                                    
                                    <asp:ListItem Value="Bike" Text="Bike"></asp:ListItem>
                                     <asp:ListItem Value="Scooty" Text="Scooty"></asp:ListItem>
                                    <asp:ListItem Value="Electric Vehicle" Text="Electric Vehicle"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">AadharNo</label>
                        <asp:TextBox ID="txtAadharno" CssClass="form-control" placeholder="Enter your AadharNo" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">Mobile</label>
                        <asp:TextBox ID="txtMobile" CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                    
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">Pincode</label>
                        <asp:TextBox ID="txtpincode" CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">VehicleNumber</label>
                        <asp:TextBox ID="txtVehiclenumber" CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">LicenseNo</label>
                        <asp:TextBox ID="txtLicenseNo" CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                </div>
                
            </div>
            <div class="row">
                <div class="col-12">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">Address</label>
                        <asp:TextBox ID="txtaddress" CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">AadharFront</label>
                      <asp:HyperLink ID="HladharFront" runat="server" Target="_blank">
                         <asp:Image ImageUrl="" ID="ImgadharFront" runat="server" Height="100px" Width="100px" />
                     </asp:HyperLink>
                    </div>

                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">AadharBack</label>
                         <asp:HyperLink ID="HlAadharback" runat="server" Target="_blank">
                              <asp:Image ImageUrl="" ID="ImgAadharBack" runat="server" Height="100px" Width="100px" />
                          </asp:HyperLink>
                    </div>
                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">LicenseFront</label>
                          <asp:HyperLink ID="HlLicenseFront" runat="server" Target="_blank">
                             <asp:Image ImageUrl="" ID="ImgLicenseFront" runat="server" Height="100px" Width="100px" />
                        </asp:HyperLink>
                    </div>


                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">LicenseBack</label>
                       <asp:HyperLink ID="HlLicenseBack" runat="server" Target="_blank">
                            <asp:Image ImageUrl="" ID="ImgLicenseBack" runat="server" Height="100px" Width="100px" />
                       </asp:HyperLink>
                    </div>
                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">ProfileImage</label>
                       <asp:HyperLink ID="HlProfileimage" runat="server" Target="_blank">
                            <asp:Image ImageUrl="" ID="Imgprofileimage" runat="server" Height="100px" Width="100px" />
                       </asp:HyperLink>
                    </div>

                </div>
               
                </div>
            </div>

      <div class="d-flex justify-content-center">
      
         <asp:LinkButton CssClass="btn btn-success mb-5" ID="btnVerify" runat="server" OnClick="btnVerify_Click">Verify</asp:LinkButton>

         <asp:LinkButton ID="btnDeaactive" runat="server" CssClass="btn btn-danger mb-5" OnClick="btnDeaactive_Click">Deaactive</asp:LinkButton>
       
     <%-- <button type="reset" class="btn btn-danger">Verify</button>--%>
   </div>
</div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

