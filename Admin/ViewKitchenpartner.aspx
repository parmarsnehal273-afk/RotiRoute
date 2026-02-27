<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminPage.master" AutoEventWireup="true" CodeFile="ViewKitchenpartner.aspx.cs" Inherits="Admin_ViewKitchenpartner" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
     <div class="card">
  <div class="card-header d-flex justify-content-between">
    <h1>Kitchen Partner Registration</h1>
  </div>
  <div class="card-body overflow-x-auto">
    
   <div class="row">
                <div class="col-6">
                    <div class="mb-3">
                        <label class="form-label">Full Name</label>
                        <asp:TextBox ID="Txtfullname" CssClass="form-control" placeholder="Enter your Full Name" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Mobile</label>
                        <asp:TextBox ID="txtmobile" CssClass="form-control" placeholder="Mobile" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                     <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">OwnercontactNo</label>
                        <asp:TextBox ID="txtownercontactno" CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">City</label>
                        <asp:DropDownList AutoPostBack="true" OnSelectedIndexChanged="Dropcityid_SelectedIndexChanged" ID="Dropcityid" CssClass="form-control" runat="server" Enabled="false"></asp:DropDownList>
                    </div>
                    
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">KitchenCategory</label>
                        <asp:DropDownList ID="Dropkitchencategory" CssClass="form-control" runat="server" Enabled="false"></asp:DropDownList>
                    </div>
                    
                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">KitchenName</label>
                        <asp:TextBox ID="txtkitchenname" CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email address</label>
                        <asp:TextBox ID="txtemail" CssClass="form-control" placeholder="you@example.com" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">KitchencontactNo</label>
                        <asp:TextBox ID="txtkitchencontactno" CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
                    </div>
                     <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">Area</label>
                        <asp:DropDownList ID="Dropareaid" CssClass="form-control" runat="server" Enabled="false">
                            <asp:ListItem Text="--- select Area ---"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">OwnerName</label>
                        <asp:TextBox ID="txtownername" CssClass="form-control" runat="server" Enabled="false"></asp:TextBox>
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
                        <label for="exampleInputEmail1" class="form-label d-block">Adharcard</label>
                      <asp:HyperLink ID="Hladharcard" runat="server" Target="_blank">
                         <asp:Image ImageUrl="" ID="Imgadharcard" runat="server" Height="100px" Width="100px" />
                     </asp:HyperLink>
                    </div>

                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">KitchenLogo</label>
                         <asp:HyperLink ID="Hlkitchenlogo" runat="server" Target="_blank">
                              <asp:Image ImageUrl="" ID="Imgkitchenlogo" runat="server" Height="100px" Width="100px" />
                          </asp:HyperLink>
                    </div>
                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">KichenPhoto</label>
                          <asp:HyperLink ID="HlKitchenphoto" runat="server" Target="_blank">
                             <asp:Image ImageUrl="" ID="Imgkitchenphoto" runat="server" Height="100px" Width="100px" />
                        </asp:HyperLink>
                    </div>


                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">KitchenbanerPhoto</label>
                       <asp:HyperLink ID="HlKitchenbanerphoto" runat="server" Target="_blank">
                            <asp:Image ImageUrl="" ID="Imgkitchenbanerphoto" runat="server" Height="100px" Width="100px" />
                       </asp:HyperLink>
                    </div>
                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">OwnerPhoto</label>
                       <asp:HyperLink ID="Hlownerphoto" runat="server" Target="_blank">
                            <asp:Image ImageUrl="" ID="Imgonwrphoto" runat="server" Height="100px" Width="100px" />
                       </asp:HyperLink>
                    </div>

                </div>
                <div class="col-6">
                     <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">AddressProof</label>
                        <asp:HyperLink ID="HlAddressProof" runat="server" Target="_blank">
                            <asp:Image ImageUrl="" ID="Imgaddressproof" runat="server" Height="100px" Width="100px" />
                        </asp:HyperLink>
                    </div>
                </div>
                <div class="col-6">
                     <div class="mb-3">
                          <label for="exampleInputEmail1" class="form-label d-block">CloudKitchenLicence</label>
                          <asp:HyperLink ID="HlCloudKitchenLicence" runat="server" Target="_blank">
                            <asp:Image ImageUrl="" ID="ImgCloudkitchenlicence" runat="server" Height="100px" Width="100px" />
                          </asp:HyperLink>
                    </div>
                </div>
            </div>

      <div class="d-flex justify-content-center">
      
         <asp:LinkButton CssClass="btn btn-success" ID="btnVerify" runat="server" OnClick="btnVerify_Click">Verify</asp:LinkButton>
       
     <%-- <button type="reset" class="btn btn-danger">Verify</button>--%>
   </div>
</div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

