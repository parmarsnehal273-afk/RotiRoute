<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="kitchenpatnerregister.aspx.cs" Inherits="client_kitchenpatnerregister" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" runat="Server">
    <section class="align-items-center m-5">
        <div class="card shadow p-4">
            <h2 class="text-center mb-4">Kitchen Partner Registration</h2>
            <div class="row">
                <div class="col-6">
                    <div class="mb-3">
                        <label class="form-label">Full Name</label>
                        <asp:TextBox ID="Txtfullname" CssClass="form-control" placeholder="Enter your Full Name" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="Txtfullname" ForeColor="Red" runat="server" ErrorMessage="Please enter name"></asp:RequiredFieldValidator>
                       <asp:RegularExpressionValidator ID="RegularExpressionValidator1" ControlToValidate="Txtfullname" ValidationExpression="[A-Za-z\s]{1,50}" ForeColor="Red" runat="server" ErrorMessage="Enter name in Alfabatic character between 1 to 50"></asp:RegularExpressionValidator>

                    </div>
                    <div class="mb-3">
                        <label class="form-label">Mobile</label>
                        <asp:TextBox ID="txtmobile" CssClass="form-control" placeholder="Mobile" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtmobile" ForeColor="Red" runat="server" ErrorMessage="please enter mobile number"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator3" ControlToValidate="txtmobile" ValidationExpression="\d{10}" ForeColor="Red" runat="server" ErrorMessage="Mobile number must be in 10 digit number"></asp:RegularExpressionValidator>
                    </div>
                     <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">OwnercontactNo</label>
                        <asp:TextBox ID="txtownercontactno" CssClass="form-control" runat="server"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="please enter Ownercontact No" ControlToValidate="txtownercontactno" ForeColor="Red"></asp:RequiredFieldValidator>
                         <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="OwnerContact No must be in 10 digit number"  ValidationExpression="\d{10}" ControlToValidate="txtownercontactno" ForeColor="Red" ></asp:RegularExpressionValidator>
                    </div>
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">City</label>
                        <asp:DropDownList AutoPostBack="true" OnSelectedIndexChanged="Dropcityid_SelectedIndexChanged" ID="Dropcityid" CssClass="form-control" runat="server"></asp:DropDownList>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="please Select city" ForeColor="Red" ControlToValidate="Dropcityid"></asp:RequiredFieldValidator>
                    </div>
                    
                    <div class= "mb-3">
                        <label for="exampleInputEmail1" class="form-label">KitchenCategory</label>
                        <asp:DropDownList ID="Dropkitchencategory" CssClass="form-control" runat="server"></asp:DropDownList>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="please Select KitchenCategory" ForeColor="Red" ControlToValidate="Dropkitchencategory"></asp:RequiredFieldValidator>
                    </div>
                    



                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">KitchenName</label>
                       <asp:TextBox ID="txtkitchenname" CssClass="form-control" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Please enter Kitchenname" ForeColor="Red" ControlToValidate="txtkitchenname"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" ErrorMessage="Enter name in Alfabatic character between 1 to 50" ValidationExpression="[A-Za-z\s]{1,50}" ForeColor="Red" ControlToValidate="txtkitchenname" ></asp:RegularExpressionValidator>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email address</label>
                        <asp:TextBox ID="txtemail" CssClass="form-control" placeholder="you@example.com" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="Please enter email" ForeColor="Red" ControlToValidate="txtemail"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" ErrorMessage="invalid email Address ...Please Email in perfact formate lik ex.abc@xyz.com " ForeColor="Red" ControlToValidate="txtemail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                    </div>
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">KitchencontactNo</label>
                        <asp:TextBox ID="txtkitchencontactno" CssClass="form-control" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ErrorMessage="please enter Kitchencontact No" ControlToValidate="txtkitchencontactno" ForeColor="Red"></asp:RequiredFieldValidator>
                         <asp:RegularExpressionValidator ID="RegularExpressionValidator6" runat="server" ErrorMessage="KitchenContact No must be in 10 digit number"  ValidationExpression="\d{10}" ControlToValidate="txtkitchencontactno" ForeColor="Red" ></asp:RegularExpressionValidator>
                    </div>
                     <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">Area</label>
                        <asp:DropDownList ID="Dropareaid" CssClass="form-control" runat="server">
                            <%-- <asp:ListItem Text="--- select Area ---"></asp:ListItem>--%>
                        </asp:DropDownList>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ErrorMessage="please select Area" ControlToValidate="Dropareaid" ForeColor="Red" ></asp:RequiredFieldValidator>
                    </div>
                    
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label">OwnerName</label>
                        <asp:TextBox ID="txtownername" CssClass="form-control" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator10" ControlToValidate="txtownername" ForeColor="Red" runat="server" ErrorMessage="Please enter Ownername"></asp:RequiredFieldValidator>
                       <asp:RegularExpressionValidator ID="RegularExpressionValidator7" ControlToValidate="txtownername" ValidationExpression="[A-Za-z\s]{1,50}" ForeColor="Red" runat="server" ErrorMessage="Enter Ownername in Alfabatic character between 1 to 50"></asp:RegularExpressionValidator>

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
                        <label for="exampleInputEmail1" class="form-label d-block">Adharcard</label>
                        <asp:FileUpload ID="FileUpload1" runat="server" />
                        <asp:Image ImageUrl="" ID="Imgadharcard" runat="server" Height="100px" Width="100px" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload1" ></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator1" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload1" OnServerValidate="CustomValidator1_ServerValidate"></asp:CustomValidator>
                    </div>

                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">KitchenLogo</label>
                        <asp:FileUpload ID="FileUpload4" runat="server" />
                        <asp:Image ImageUrl="" ID="Imgkitchenlogo" runat="server" Height="100px" Width="100px" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload4" ></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator2" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload4" OnServerValidate="CustomValidator2_ServerValidate"></asp:CustomValidator>
                    </div>
                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">KichenPhoto</label>
                        <asp:FileUpload ID="FileUpload2" runat="server" />
                        <asp:Image ImageUrl="" ID="Imgkitchenphoto" runat="server" Height="100px" Width="100px" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator14" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload2" ></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator3" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload2" OnServerValidate="CustomValidator3_ServerValidate"></asp:CustomValidator>
                    </div>

                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">KitchenbanerPhoto</label>
                        <asp:FileUpload ID="FileUpload5" runat="server" />
                        <asp:Image ImageUrl="" ID="Imgkitchenbanerphoto" runat="server" Height="100px" Width="100px" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator15" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload5" ></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator4" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload5" OnServerValidate="CustomValidator4_ServerValidate"></asp:CustomValidator>
                    </div>
                </div>
                <div class="col-6">
                    <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">OwnerPhoto</label>
                        <asp:FileUpload ID="FileUpload3" runat="server" />
                        <asp:Image ImageUrl="" ID="Imgonwrphoto" runat="server" Height="100px" Width="100px" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator16" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload3" ></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator5" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload3" OnServerValidate="CustomValidator5_ServerValidate"></asp:CustomValidator>
                    </div>

                </div>
                <div class="col-6">
                     <div class="mb-3">
                        <label for="exampleInputEmail1" class="form-label d-block">AddressProof</label>
                        <asp:FileUpload ID="FileUpload6" runat="server" />
                        <asp:Image ImageUrl="" ID="Imgaddressproof" runat="server" Height="100px" Width="100px" />
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator17" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload6" ></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator6" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload6" OnServerValidate="CustomValidator6_ServerValidate"></asp:CustomValidator>
                    </div>
                </div>
                <div class="col-6">
                     <div class="mb-3">
                          <label for="exampleInputEmail1" class="form-label d-block">CloudKitchenLicence</label>
                        <asp:FileUpload ID="FileUpload7" runat="server" />
                        <asp:Image ImageUrl="" ID="ImgCloudkitchenlicence" runat="server" Height="100px" Width="100px" />
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator18" runat="server" ErrorMessage="Please select Image" ForeColor="Red" ControlToValidate="FileUpload7" ></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="CustomValidator7" runat="server" ErrorMessage="Please Upload File in 20MB" ForeColor="Red" ControlToValidate="FileUpload7" OnServerValidate="CustomValidator7_ServerValidate"></asp:CustomValidator>
                    </div>
                </div>
            </div>

            <asp:LinkButton CssClass="btn btn-warning" ID="btnReg" OnClick="btnReg_Click" runat="server">Register</asp:LinkButton>

            <p class="text-center mt-3">Already have an account? <a href="login.aspx">Login</a></p>
        </div>
    </section>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" runat="Server">
</asp:Content>

