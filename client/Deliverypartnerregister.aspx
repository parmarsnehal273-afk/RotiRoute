<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="Deliverypartnerregister.aspx.cs" Inherits="client_Deliverypartnerregister" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">

 <section class="align-items-center m-5">
        <div class="card shadow p-4">
            <h2 class="text-center mb-4">Delivery Partner Registration</h2>
            <div class="row">
                <div class="col-6">
                    <div class="mb-3">
                        <label class="form-label">Full Name</label>
                        <asp:TextBox ID="Txtfullname" CssClass="form-control" placeholder="Enter your Full Name" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="Txtfullname" ForeColor="Red" runat="server" ErrorMessage="Please enter name"></asp:RequiredFieldValidator>
                       <asp:RegularExpressionValidator ID="RegularExpressionValidator1" ControlToValidate="Txtfullname" ValidationExpression="[A-Za-z\s]{1,50}" ForeColor="Red" runat="server" ErrorMessage="Enter name in Alfabatic character between 1 to 50"></asp:RegularExpressionValidator>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">City</label>
                      <asp:DropDownList ID="Dropcity" CssClass="form-control" runat="server"></asp:DropDownList>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="please Select city" ForeColor="Red" ControlToValidate="Dropcity"></asp:RequiredFieldValidator>
                    </div>
                     <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">Email</label>
                        <asp:TextBox ID="Txtemail" CssClass="form-control" placeholder="you@example.com" runat="server"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="Please enter email" ForeColor="Red" ControlToValidate="Txtemail"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" ErrorMessage="invalid email Address ...Please Email in perfact formate lik ex.abc@xyz.com " ForeColor="Red" ControlToValidate="Txtemail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                    </div>
                   
                    
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">VehicleType</label>
                       <asp:DropDownList ID="Dropvehicle" CssClass="form-control" placeholder="Vehicletype" runat="server">
                                    <asp:ListItem Value="" Text="---- SELECT VEHICLETYPE ----"></asp:ListItem>                                    
                                    <asp:ListItem Value="Bike" Text="Bike"></asp:ListItem>
                                     <asp:ListItem Value="Scooty" Text="Scooty"></asp:ListItem>
                                    <asp:ListItem Value="Electric Vehicle" Text="Electric Vehicle"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ErrorMessage="please select Vehicle Type" ControlToValidate="Dropvehicle" ForeColor="Red" ></asp:RequiredFieldValidator>
                    </div>

                       <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">AadharNo</label>
                               <asp:TextBox ID="TxtAadharno" CssClass="form-control" runat="server"></asp:TextBox>
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server" ErrorMessage="Please enter AadharNo" ForeColor="Red" ControlToValidate="TxtAadharno"></asp:RequiredFieldValidator>
                           <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" ErrorMessage="Enter Valid 12 digit Aadhar Number" ForeColor="Red" ControlToValidate="TxtAadharno" ValidationExpression="^[2-9]{1}[0-9]{11}$"></asp:RegularExpressionValidator>
                    </div>
                    
                    



                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">Mobile</label>
                        <asp:TextBox ID="txtmobile" CssClass="form-control" runat="server"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtmobile" ForeColor="Red" runat="server" ErrorMessage="please enter mobile number"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator3" ControlToValidate="txtmobile" ValidationExpression="\d{10}" ForeColor="Red" runat="server" ErrorMessage="Mobile number must be in 10 digit number"></asp:RegularExpressionValidator>
                    </div>
                  
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">Pincode</label>
                        <asp:TextBox ID="txtpincode" CssClass="form-control" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txtpincode" ForeColor="Red" runat="server" ErrorMessage="please enter Pincode."></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" ControlToValidate="txtpincode" ValidationExpression="\d{6}" ForeColor="Red" runat="server" ErrorMessage="Pincode must be in 6 digit number"></asp:RegularExpressionValidator>
                    </div>
                    
                    
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">VehicleNumber</label>
                        <asp:TextBox ID="txtvno" CssClass="form-control" runat="server"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator15" runat="server" ErrorMessage="Please enter Vehicle Number" ForeColor="Red" ControlToValidate="txtvno"></asp:RequiredFieldValidator>
                           <asp:RegularExpressionValidator ID="RegularExpressionValidator7" runat="server" ErrorMessage="Enter valid Vehicle Number (Ex: GJ05AB1234)" ForeColor="Red" ControlToValidate="txtvno" ValidationExpression="^[A-Z]{2}[ -]?[0-9]{1,2}[ -]?[A-Z]{1,2}[ -]?[0-9]{4}$"></asp:RegularExpressionValidator>
                    </div>

                      <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">LicenseNo</label>
                        <asp:TextBox ID="txtlno" CssClass="form-control" runat="server"></asp:TextBox>
                          <asp:RequiredFieldValidator ID="RequiredFieldValidator14" runat="server" ErrorMessage="Please Enter LicenseNo" ForeColor="Red" ControlToValidate="txtlno" ></asp:RequiredFieldValidator>
                          <asp:RegularExpressionValidator ID="RegularExpressionValidator6" runat="server" ErrorMessage="Enter valid Driving License Number(Ex:GJ0920250000936)" ForeColor="Red" ControlToValidate="txtlno" ValidationExpression="^[A-Z]{2}[0-9]{2}[0-9]{4}[0-9]{7}$"></asp:RegularExpressionValidator>
                       </div>
                </div>
                
            </div>
            <div class="row">
                <div class="col-12">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">Address</label>
                        <asp:TextBox ID="txtaddress" CssClass="form-control" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ErrorMessage="please enter Address" ForeColor="Red" ControlToValidate="txtaddress"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator8" runat="server" ErrorMessage="Address minimum 10 Character" ForeColor="Red" ControlToValidate="txtaddress" ValidationExpression="^.{10,300}$"></asp:RegularExpressionValidator>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">AdharcardFront</label>
                        <asp:FileUpload ID="FileUpload1" runat="server" />
                        <asp:Image ImageUrl="" ID="Imgadharcard" runat="server" Height="100px" Width="100px" />
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload1" ></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator5" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload1" OnServerValidate="CustomValidator5_ServerValidate"></asp:CustomValidator>
                    </div>

                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">AadhaarBack</label>
                        <asp:FileUpload ID="FileUpload4" runat="server" />
                        <asp:Image ImageUrl="" ID="Imgkitchenlogo" runat="server" Height="100px" Width="100px" />
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload4" ></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator1" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload4" OnServerValidate="CustomValidator1_ServerValidate1"></asp:CustomValidator>
                    </div>
                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">LicenseFront</label>
                        <asp:FileUpload ID="FileUpload2" runat="server" />
                        <asp:Image ImageUrl="" ID="Imgkitchenphoto" runat="server" Height="100px" Width="100px" />
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload2" ></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator2" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload2" OnServerValidate="CustomValidator2_ServerValidate"></asp:CustomValidator>
                    </div>


                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">LicenseBack</label>
                        <asp:FileUpload ID="FileUpload5" runat="server" />
                        <asp:Image ImageUrl="" ID="Imgkitchenbanerphoto" runat="server" Height="100px" Width="100px" />
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload5" ></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator3" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload5" OnServerValidate="CustomValidator3_ServerValidate"></asp:CustomValidator>
                    </div>
                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">ProfileImage</label>
                        <asp:FileUpload ID="FileUpload3" runat="server" />
                        <asp:Image ImageUrl="" ID="Imgonwrphoto" runat="server" Height="100px" Width="100px" />
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload3" ></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator4" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload3" OnServerValidate="CustomValidator4_ServerValidate"></asp:CustomValidator>
                    </div>

                </div>
              
            </div>

            <asp:LinkButton CssClass="btn btn-warning" ID="btnReg" OnClick="btnReg_Click" runat="server">Register</asp:LinkButton>

            <p class="text-center mt-3">Already have an account? <a href="login.aspx">Login</a></p>
        </div>
    </section>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

