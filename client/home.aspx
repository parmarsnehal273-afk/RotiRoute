<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="home.aspx.cs" Inherits="home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server"></asp:Content>
     
<asp:Content ID="Content2" ContentPlaceHolderID="Contentpage" Runat="Server">
      <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <h1>Fresh, Homemade & Delivered</h1>
            <p>Your one-stop portal for home tiffin & cloud kitchen services</p>
            <a href="#services" class="btn btn-warning btn-lg mt-3">Explore Now</a>
        </div>
    </section>

    <!-- About Section -->
    <section id="about" class="about-section">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6">
                    <img src="https://images.unsplash.com/photo-1627308595229-7830a5c91f9f" class="img-fluid rounded shadow" alt="About RotiRoute">
                </div>
                <div class="col-lg-6 mt-4 mt-lg-0">
                    <h2>About RotiRoute</h2>
                    <p>RotiRoute is a platform connecting home-based tiffin providers and cloud kitchens with customers seeking fresh, homemade meals. Whether you’re a student, working professional, or family, our mission is to ensure healthy, affordable, and delicious food is just a click away.</p>
                    <p>We aggregate the best home chefs and kitchens in your city, providing transparent pricing, real reviews, and doorstep delivery options.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Services Section -->
    <section id="services" class="py-5 bg-light">
        <div class="container">
            <h2 class="text-center mb-5">Our Services</h2>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card shadow-sm h-100">
                        <img src="https://images.unsplash.com/photo-1600891964599-f61ba0e24092" class="card-img-top" alt="Daily Tiffin">
                        <div class="card-body">
                            <h5 class="card-title">Daily Tiffin Plans</h5>
                            <p class="card-text">Fresh home-cooked meals delivered daily to your doorstep with flexible subscription plans.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card shadow-sm h-100">
                        <img src="https://cdn.pixabay.com/photo/2015/04/18/13/23/kitchen-728727_1280.jpg" class="card-img-top" alt="Cloud Kitchens">
                        <div class="card-body">
                            <h5 class="card-title">Cloud Kitchen Directory</h5>
                            <p class="card-text">Discover top-rated cloud kitchens in your area with curated menus and verified reviews.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card shadow-sm h-100">
                        <img src="https://cdn.pixabay.com/photo/2017/07/31/21/37/people-2561314_1280.jpg" class="card-img-top" alt="Custom Orders">
                        <div class="card-body">
                            <h5 class="card-title">Custom Orders</h5>
                            <p class="card-text">Order personalized meals for events, parties, or specific dietary requirements with ease.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Contact Section -->
    <section id="contact" class="py-5">
        <div class="container">
            <h2 class="text-center mb-4">Contact Us</h2>
            <div class="row justify-content-center">
                <div class="col-lg-6">
                    <div>
                         <div class="mb-3">
                       <label class="form-label">Your Name</label>
                        <asp:TextBox ID="TextBox1" Cssclass="form-control" placeholder="Enter your name" runat="server"></asp:TextBox>
                       </div>
                       <div class="mb-3">
                      <label class="form-label">Email Address</label>
                  <asp:TextBox ID="TextBox2" Cssclass="form-control" placeholder="you@example.com" runat="server"></asp:TextBox>
                </div>
                <div class="mb-3">
                    <label class="form-label">Message</label>
               <asp:TextBox ID="TextBox3" Cssclass="form-control" rows="4" placeholder="Write your message..." TextMode="MultiLine" Height=250px runat="server"></asp:TextBox>
                </div>
                <asp:LinkButton ID="button1"  Cssclass="btn btn-warning" OnClick="button1_Click" runat="server">Send Message</asp:LinkButton>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

