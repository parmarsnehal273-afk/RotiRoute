<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="Subin.aspx.cs" Inherits="client_Subin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* Huge Highlight Buttons */
        .food-btn{
            height:120px;
            font-size:28px;
            font-weight:600;
            border-radius:15px;
            box-shadow:0 8px 20px rgba(0,0,0,0.15);
            transition:0.3s;
        }

        .food-btn:hover{
            transform:translateY(-5px) scale(1.03);
            box-shadow:0 12px 25px rgba(0,0,0,0.25);
        }

        .insta{
            background:linear-gradient(45deg,#ff512f,#dd2476);
            color:white;
        }

        .subscription{
            background:linear-gradient(45deg,#11998e,#38ef7d);
            color:white;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" runat="Server">

    <div class="container py-5 my-5">

        <!-- Breadcrumb -->
        <nav class="mb-3">
            <small class="text-muted">Home / RotiRoute</small>
        </nav>
        


        <h2 id="lblKitchenName" runat="server" class="fw-bold mb-3"></h2>





       

        <!-- Info Card -->
        <%--<div class="card border-0 shadow-sm rounded-4 mb-4">
            <div class="card-body">
                <div class="d-flex align-items-center mb-2">
                    <span class="rating-badge me-2">
                        <i class="bi bi-star-fill"></i>4.1
                    </span>
                    <span class="fw-semibold">5.9K+ ratings</span>
                    <span class="mx-2">•</span>
                    <span>₹250 for two</span>
                </div>

                <p class="text-danger mb-2">South Indian, Chinese</p>

                <div class="d-flex align-items-center text-muted">
                    <i class="bi bi-geo-alt me-2"></i>
                    <span class="me-3">Outlet · Already updated</span>
                    <i class="bi bi-clock me-2"></i>
                    <span>30–35 mins</span>
                </div>
            </div>
        </div>--%>

        <!-- Deals 
        <h5 class="fw-bold mb-3">Deals for you</h5> -->

      <!--  <div class="d-flex gap-3 overflow-auto mb-4">

            <div class="deal-card">
                <div class="d-flex align-items-center">
                    <i class="bi bi-lightning-fill text-primary fs-3 me-3"></i>
                    <div>
                        <div class="fw-bold">Items at ₹75</div>
                        <small class="text-muted">ON SELECT ITEMS</small>
                    </div>
                </div>
            </div>

            <div class="deal-card">
                <div class="d-flex align-items-center">
                    <i class="bi bi-percent text-warning fs-3 me-3"></i>
                    <div>
                        <div class="fw-bold">70% Off upto ₹140</div>
                        <small class="text-muted">USE ENDOFYEARSale</small>
                    </div>
                </div>
            </div>

        </div> -->

        <div class="row my-3">
            <div class="col-6 text-center">
                 <asp:LinkButton ID="menusubscription" CssClass="btn food-btn insta w-100 d-flex align-items-center justify-content-center" OnClick="menusubscription_Click" runat="server"> 🍔 Insta Food</asp:LinkButton>

            </div>
             <div class="col-6 text-center">
        <asp:LinkButton ID="menudescription"  CssClass="btn food-btn subscription w-100 d-flex align-items-center justify-content-center" OnClick="menudescription_Click" runat="server">  📅 Subscription Food</asp:LinkButton>

            </div>
        </div>
        <!-- Menu Search -->
        <div class="text-center mb-3 fw-semibold">— MENU —</div>

        <%--<input type="text" class="form-control search-box" placeholder="Search for dishes">--%>
    </div>

    <!-- Floating Menu Button -->
    <%--<button class="menu-fab">MENU</button>--%>
    <div class="container my-3 pb-5">

        <!-- CATEGORY -->
        <%--<div class="category">Curries (Veg)</div>--%>

        <!-- MENU ITEM -->

        <asp:Repeater ID="Repet1" runat="server" OnItemCommand="Repet1_ItemCommand">

            

            <ItemTemplate>


                <div class="menu-item d-flex justify-content-between align-items-center">

                 
                    <div style="width:250px;" >
                          <asp:Image ID="Image1" ImageUrl='<%#Eval("FoodPhoto") %>' CssClass="d-block w-100" Height="150px"  runat="server" />
                       
                        <div class="fw-semibold"><%#Eval("FoodTitle") %></div>
                        <div class="text-muted"><%#Eval("Price") %></div>
                    </div>
                    <div class="text-center d-flex">
                       <!-- <img src="https://via.placeholder.com/100?text=Food" class="food-img mb-1"> -->

                       <!--   <asp:TextBox ID="textbox1" TextMode="Number" min="1" max="10" Text="1" Cssclass="form-control" runat="server"></asp:TextBox> -->
                        
                        <asp:TextBox  ID="textqty" TextMode="Number" min="1" MaxLength="10" Text="1" CssClass="form-control" runat="server"></asp:TextBox>
                        
                         <asp:LinkButton CommandName="AddCart" CommandArgument='<%#Eval("kitchenMenuid") %>'  CssClass="btn btn-success mx-3" ID="btnadd" runat="server" >ADD </asp:LinkButton>

                       <!-- <div class="qty-box d-none">
                            <div class="btn-group btn-group-sm">
                                <button class="btn btn-outline-secondary minus" type="button">-</button>
                                <input type="text" value="1" readonly>
                                <button class="btn btn-outline-secondary plus" type="button">+</button>
                            </div>
                        </div> -->
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>



    </div>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" runat="Server">
</asp:Content>

