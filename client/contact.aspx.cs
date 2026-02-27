using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class contact : System.Web.UI.Page
{
    
    protected void Page_Load(object sender, EventArgs e)
    {
        
    }
    protected void LinkButton1_Click(object sender, EventArgs e)
    {
        if (emailsender.SendMail(TextBox1.Text, TextBox2.Text, TextBox3.Text) == true)
        {
            Response.Write("<script>alert('your email is successfully send')</script>");

        }
        else
        {
            Response.Write("<script>alert('Something wrong is mail services')</script>");
        }


        string EmailTemplatePath = Server.MapPath("~/client/EmailTemplats/contact.html");
        string MessageBody = File.ReadAllText(EmailTemplatePath);
        MessageBody = MessageBody.Replace("[User]", TextBox1.Text);
        MessageBody = MessageBody.Replace("[Email]", TextBox2.Text);
        if (emailsender.SendMail(TextBox1.Text,TextBox2.Text, MessageBody) == true)
        {
            Response.Write("<script>alert('your email is successfully send')</script>");

        }
        else
        {
            Response.Write("<script>alert('Something wrong is mail services')</script>");
        }

      
      

    }
}