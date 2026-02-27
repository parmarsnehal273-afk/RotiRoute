<%@ Page Title="" Language="C#" MasterPageFile="~/deliverypartner/delivery.master" AutoEventWireup="true" CodeFile="Createprofile.aspx.cs" Inherits="deliverypartner_Createprofile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
     <div class="container-fluid">
    <div class="row">

       

        <!-- Main Content -->
        <div class="col-md-8 m-auto p-4">

            <!-- Top Navbar -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3>Delivery Partner Profile</h3>
             
            </div>

            <!-- Profile Card -->
            <div class="card profile-card shadow-sm mb-4">
                <div class="card-body text-center">
                    <asp:Image ID="Imageprofile" runat="server" Width="150px" CssClass="rounded-circle" Height="150px" />
                  <!--  <img src="https://i.pravatar.cc/150?img=3" class="profile-img mb-3"> -->
                    <h4><span id="lblname" runat="server"></span></h4>
                    <p class="text-muted">Delivery Executive</p>
                    <span class="badge bg-success">Active</span>

                    <div class="row mt-4">
                        <div class="col-md-3">
                            <h6>Email</h6>
                            <p><span id="lblemail" runat="server"></span></p>
                        </div> 
                        <div class="col-md-3">
                            <h6>Mobile</h6>
                            <p><span id="lblmobile" runat="server"></span></p>
                        </div>
                        <div class="col-md-3">
                            <h6>Vehicle</h6>
                            <p><span id="lblvehical" runat="server"></span></p>
                        </div>
                        <div class="col-md-3">
                            <h6>Joining Date</h6>
                            <p><span id="lbldate" runat="server"></span></p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Earnings + Stats -->
            <div class="row">

                <!-- Earnings -->
               
                  
                <div class="col-md-4">
                    <div class="p-4 earning-box shadow">
                        <h5>Total Earnings</h5>
                        <h2>₹<span id="lblerning" runat="server"></span></h2>
                      
                    </div>
                </div>
                      

                <!-- Stats -->
                <div class="col-md-4">
                    <div class="card stat-card shadow-sm text-center p-3">
                        <h5>Total Deliveries</h5>
                        <h2><span id="totaldeliveris" runat="server"></span></h2>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card stat-card shadow-sm text-center p-3">
                        <h5>Pending Orders</h5>
                        <h2><span id="pendingorder" runat="server"></span></h2>
                    </div>
                </div>

            </div>

            <!-- Recent Activity -->
        <%--    <div class="card mt-4 shadow-sm">
                <div class="card-header bg-white">
                    <h5>Recent Deliveries</h5>
                </div>
                <div class="card-body">
                    <table class="table table-striped">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Customer</th>
                                <th>Date</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>#1023</td>
                                <td>Amit Patel</td>
                                <td>18 Feb 2026</td>
                                <td><span class="badge bg-success">Delivered</span></td>
                            </tr>
                            <tr>
                                <td>#1020</td>
                                <td>Neha Shah</td>
                                <td>17 Feb 2026</td>
                                <td><span class="badge bg-success">Delivered</span></td>
                            </tr>
                            <tr>
                                <td>#1018</td>
                                <td>Ravi Kumar</td>
                                <td>16 Feb 2026</td>
                                <td><span class="badge bg-warning text-dark">Pending</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div> ---%>
           
        </div>
    </div>
</div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

