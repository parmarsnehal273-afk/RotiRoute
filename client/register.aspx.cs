using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;

public partial class register : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataSet ds;

    void mycon()
    {
        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|Rotiroute.mdf;Integrated Security=True");
        con.Open();
    }

    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnReg_Click(object sender, EventArgs e)
    {
        mycon();
        cmd = new SqlCommand("Select UserId from UserTbl where Email=@em or Mobile=@mb", con);
        cmd.Parameters.AddWithValue("@em", Txtemail.Text);
        cmd.Parameters.AddWithValue("@mb", Txtmob.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            Response.Write("<script>alert('Your Email or Mobile No is All Ready Existed.')</script>");
        }
        else
        {

            mycon();
            cmd = new SqlCommand("insert into UserTbl values(@uesty,@nm,@em,@mob,@ps,@ver,@active,@date)", con);
            cmd.Parameters.AddWithValue("@uesty", "1");
            cmd.Parameters.AddWithValue("@nm", Txtfullname.Text);
            cmd.Parameters.AddWithValue("@em", Txtemail.Text);
            cmd.Parameters.AddWithValue("@mob", Txtmob.Text);
            cmd.Parameters.AddWithValue("@ps", Txtpassword.Text);
            cmd.Parameters.AddWithValue("@ver", 0);
            cmd.Parameters.AddWithValue("@active", 1);
            cmd.Parameters.AddWithValue("@date", System.DateTime.Now.ToString());
            

            string EmailTemplate = File.ReadAllText(Server.MapPath("~/EmailTemplate/customerRegistration.html"));
            EmailTemplate = EmailTemplate.Replace("{{CustomerName}}", Txtfullname.Text);
            EmailTemplate = EmailTemplate.Replace("{{Email}}", Txtemail.Text);
            EmailTemplate = EmailTemplate.Replace("{{Year}}", DateTime.Now.ToString());
            //EmailTemplate = EmailTemplate.Replace("{{LoginLink}}",client/login.aspx);

            if (emailsender.SendMail(" Welcome ! your customer Account Is Ready.", Txtemail.Text, EmailTemplate) == true)
            {
                int row = cmd.ExecuteNonQuery();
                

                if (row > 0)
                {
                    Response.Write("<script>alert('your Data is Successfully stored')</script>");
                    Txtfullname.Text = "";
                    Txtemail.Text = "";
                    Txtmob.Text = "";
                    Txtpassword.Text = "";
                }

                con.Close();
                con.Dispose();
                cmd.Dispose();
                da.Dispose();
                ds.Dispose();
                Response.Write("<script>alert('Customer email is successfully send')</script>");
            }
            else
            {
                Response.Write("<script>alert('something wrong is mail services')</script>");

            }

        }
    }
   
}