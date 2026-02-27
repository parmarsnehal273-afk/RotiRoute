<%@ Page Title="" Language="C#" MasterPageFile="~/client/MasterPage.master" AutoEventWireup="true"  EnableEventValidation="false" CodeFile="contact.aspx.cs" Inherits="contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPage" Runat="Server">
     <section class="py-5 mt-5">
        <div class="container">
            <h1 class="mb-4">Contact Us</h1>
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
               
                <asp:LinkButton ID="LinkButton1"  Cssclass="btn btn-warning" OnClick="LinkButton1_Click" runat="server">Send Message</asp:LinkButton>
            </div>
        </div>
    </section>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentJavaScript" Runat="Server">
</asp:Content>

