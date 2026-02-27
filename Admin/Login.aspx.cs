using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Login : System.Web.UI.Page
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
    protected void btnlogin_Click(object sender, EventArgs e)
    {
        mycon();
        cmd = new SqlCommand("select * from UserTbl where Email=@em and Password=@ps", con);
        cmd.Parameters.AddWithValue("@em", Emailaddress.Text);
        cmd.Parameters.AddWithValue("@ps", password.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {
            if (ds.Tables[0].Rows[0]["IsActive"].ToString() == "True")
            {
                if (ds.Tables[0].Rows[0]["UserType"].ToString() == "0")
                {
                    Session["AUser"] = ds.Tables[0].Rows[0]["UserId"].ToString();
                    Response.Redirect("/Admin/Dashboard.aspx");
                }
                else
                {
                    Response.Write("<script>alert('Your Account is not Active')</script>");
                }

            }
        }
        else
        {

            Response.Write("<script>alert('Please enter correct email or password')</script>");
        }

       /*if (ds.Tables[0].Rows.Count > 0)
        {
            Session["AUser"] = ds.Tables[0].Rows[0]["UserId"].ToString();
            Response.Redirect("/Admin/Dashboard.aspx");
           
        }
        else
        {
            Response.Write("<script>alert('Email or password Are wrong')</script>");
        }
      */

        con.Close();
        con.Dispose();
        cmd.Dispose();
        ds.Dispose();
        da.Dispose();
    }
}