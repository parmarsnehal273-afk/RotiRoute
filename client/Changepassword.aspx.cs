using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_Changepassword : System.Web.UI.Page
{


    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter da;
    DataSet ds;

    void mycon()
    {
        con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=|DataDirectory|\Rotiroute.mdf;Integrated Security=True");
        con.Open();
    }

    
   
    protected void Page_Load(object sender, EventArgs e)
    {
       
    }
    protected void btnchangepas_Click(object sender, EventArgs e)
    {



        if (Session["User"] != null)
        {
            mycon();

            cmd = new SqlCommand("select UserId from UserTbl where Password=@ps and UserId=@id", con);
            cmd.Parameters.AddWithValue("@ps", txtoldpass.Text);
            cmd.Parameters.AddWithValue("@id", Session["User"].ToString());

            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count == 0)
            {
                Response.Write("<script>alert('Old password incorrect')</script>");
            }
            else
            {
                mycon();
                cmd = new SqlCommand("Update UserTbl set Password=@newpwd where UserId=@id and Password=@oldpwd ", con);
                cmd.Parameters.AddWithValue("@newpwd", txtnewpass.Text);
                cmd.Parameters.AddWithValue("@oldpwd ", txtoldpass.Text);
                cmd.Parameters.AddWithValue("@id ", Session["User"].ToString());
                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);
                cmd.ExecuteNonQuery();

                Response.Write("<script>alert('password  changed successfully')</script>");
            }

            con.Close();
            con.Dispose();
            ds.Dispose();
            da.Dispose();

        }
    }
}