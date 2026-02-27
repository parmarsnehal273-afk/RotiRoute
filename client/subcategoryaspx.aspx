            <%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" CodeFile="subcategoryaspx.aspx.cs" Inherits="client_subcategoryaspx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
  <div class="pt-5 mt-5 mb-5">
        <div class="header">Kitchen  SubMenu</div>

        <div class="menu">

            <div class="row">

                <asp:Repeater ID="rptMenu" runat="server">

                    <ItemTemplate>
                        <!-- Item 1 -->

                       <div class="col-4 mb-3">
                            <div class="card">
                            <a href='menu-in.aspx?SubCatId=<%#Eval("SubCategoryId") %><%=Request.QueryString["FoodType"] != null?"&FoodType="+Request.QueryString["FoodType"].ToString():"" %><%=Request.QueryString["CatId"] != null?"&CatId="+Request.QueryString["CatId"].ToString():"" %>' class="text-black text-decoration-none">
                                <asp:Image ID="Image1" ImageUrl='<%#Eval("Icon")%>' runat="server" />





                                <div class="card-body">
                                    <a href="menu-in.aspx" class="text-black text-decoration-none">
                                        <div class="item-name"><%#Eval("Subcategory") %></div>
                                    </a>
                                </div>
                            </a>
                        </div>
                       </div>


                    </ItemTemplate>
                </asp:Repeater>
            </div>



            <!-- Item 1 -->

            <%-- <div class="card">
      <a href="menu-in.aspx" class="text-black text-decoration-none"><img src="https://images.unsplash.com/photo-1600891964599-f61ba0e24092" alt="Pizza">
      </a><div class="card-body">
        <a href="menu-in.aspx" class="text-black text-decoration-none"><div class="item-name">Margherita Pizza</div></a>
        <div class="item-desc">Cheese, tomato sauce & fresh basil</div>
        <div class="price">₹249</div>
      </div>
    </div>

    <!-- Item 2 -->
    <div class="card">
      <img src="https://images.unsplash.com/photo-1550547660-d9450f859349" alt="Burger">
      <div class="card-body">
        <div class="item-name">Veg Burger</div>
        <div class="item-desc">Crispy patty with fresh veggies</div>
        <div class="price">₹149</div>
      </div>
    </div>

    <!-- Item 3 -->
    <div class="card">
      <img src="https://images.unsplash.com/photo-1546069901-ba9599a7e63c" alt="Pasta">
      <div class="card-body">
        <div class="item-name">White Sauce Pasta</div>
        <div class="item-desc">Creamy pasta with herbs</div>
        <div class="price">₹199</div>
      </div>
    </div>

    <!-- Item 4 -->
    <div class="card">
      <img src="https://images.unsplash.com/photo-1625944525533-473f1a3f3f9c" alt="Biryani">
      <div class="card-body">
        <div class="item-name">Veg Biryani</div>
        <div class="item-desc">Aromatic rice with spices</div>
        <div class="price">₹229</div>
      </div>
    </div>--%>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

