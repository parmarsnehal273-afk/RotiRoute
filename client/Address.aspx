<%@ Page Title="" Language="C#" MasterPageFile="~/client/Profile.master" AutoEventWireup="true" CodeFile="Address.aspx.cs" Inherits="client_Address" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ProfileContent" Runat="Server">
    <div class="container mt-4">
    <div class="col-md-8 mx-auto">

      

        <!-- HOME Address -->
        <div class="address-card d-flex justify-content-between">
            <div>
                <span class="address-type">HOME</span>
                <div class="fw-bold"> <strong>
                <asp:Label ID="lblName" runat="server"></asp:Label>
                </strong> &nbsp;   <span class="ms-0">
                                    <asp:Label ID="lblPhone" runat="server"></asp:Label>
                                     </span></div>
                <div class="text-muted small">
                    <strong>
                                                            <asp:Label ID="lbladdres" runat="server"></asp:Label>
                                                        </strong>
                                                        ,
                       
                                                        <strong>
                                                            <asp:Label ID="lblnear" runat="server"></asp:Label>
                                                        </strong>,<br />



                                                        <strong>
                                                            <asp:Label ID="lblcity" runat="server"></asp:Label>
                                                        </strong>
                                                        ,
                         
                                                        <strong>
                                                            <asp:Label ID="lblarea" runat="server"></asp:Label>
                                                        </strong>
                                                        ,
                     
                                                        <strong>
                                                            <asp:Label ID="lbllocl" runat="server"></asp:Label>
                                                        </strong>
                                                        ,<br />

                                                        <strong>
                                                            <asp:Label ID="lbladdresstype" runat="server"></asp:Label>
                                                        </strong>

                                                        -

                      

                                                        <small class="text-muted">
                                                            <asp:Label ID="lblpin" runat="server"></asp:Label>

                                                        </small>
                </div>
            </div>
            <div class="three-dot">
                <i class="bi bi-three-dots-vertical"></i>
            </div>
        </div>

       

    </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="JavaScriptContent" Runat="Server">
</asp:Content>

