<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="menu-in.aspx.cs" Inherits="client_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- Bootstrap 5 CDN -->




</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" runat="Server">


    <div class="container " style="margin: 100px auto;">
        <div class="d-flex gap-2 mb-3 overflow-auto">
            <button class="btn btn-light filter-btn">Filters</button>
            <button class="btn btn-light filter-btn">⚡ Near & Fast</button>
            <button class="btn btn-light filter-btn">Under ₹150</button>
            <button class="btn btn-light filter-btn">Rating</button>
        </div>
        <div class="row">

            <asp:Repeater ID="Rptmenuin" runat="server">
                <ItemTemplate>

                    <div class="col-4">
                        <!-- Filters -->


                        <!-- Card 1 -->
                        <div class="card restaurant-card mb-3">
                            <!-- <img src="https://images.unsplash.com/photo-1604382354936-07c5d9983bd3" class="card-img-top"> -->


                            <a href='Subin.aspx?kid=<%#Eval("UserId") %><%=Request.QueryString["FoodType"] != null?"&FoodType="+Request.QueryString["FoodType"].ToString():"" %><%=Request.QueryString["CatId"] != null?"&CatId="+Request.QueryString["CatId"].ToString():"" %><%=Request.QueryString["SubCatId"] != null?"&SubCatId="+Request.QueryString["SubCatId"].ToString():"" %>'>
                                <asp:Image ID="Image1" ImageUrl='<%# Eval("KitchenLogo") %>' runat="server" class="card-img-top" />
                            </a>



                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <h5 class="mb-0"><%# Eval("Kitchenname") %></h5>
                                    <!-- <span class="rating">4.4 ★</span> -->
                                    <a href='Subin.aspx?kid=<%#Eval("UserId") %><%=Request.QueryString["FoodType"] != null?"&FoodType="+Request.QueryString["FoodType"].ToString():"" %><%=Request.QueryString["CatId"] != null?"&CatId="+Request.QueryString["CatId"].ToString():"" %><%=Request.QueryString["SubCatId"] != null?"&SubCatId="+Request.QueryString["SubCatId"].ToString():"" %>' class="btn btn-success">View menu</a>




                                </div>

                                <div class="text-muted small mt-1">
                                    ⏱ 20-25 mins • 📍 1.3 km
           
                                </div>

                                <div class="offer mt-2">
                                    🔵 FLAT 50% OFF
           
                                </div>
                            </div>
                        </div>
                    </div>

                </ItemTemplate>

            </asp:Repeater>

        </div>


    </div>



</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" runat="Server">
</asp:Content>

