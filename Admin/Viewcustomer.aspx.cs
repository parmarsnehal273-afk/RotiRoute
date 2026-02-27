using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_Viewcustomer : System.Web.UI.Page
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
    void Griddata()
    {
        if (Request.QueryString["uid"] != null)
        {

            mycon();
            cmd = new SqlCommand("select * from UserTbl where UserId=@id", con);
            cmd.Parameters.AddWithValue("@id", Request.QueryString["uid"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);


            Txtfullname.Text = ds.Tables[0].Rows[0]["UserName"].ToString();
            txtmobile.Text = ds.Tables[0].Rows[0]["Mobile"].ToString();
            txtemail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
            

            
            con.Close();
            con.Dispose();
            cmd.Dispose();
            ds.Dispose();
            da.Dispose();
           
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            
            Griddata();

        }
    }
   
   
    protected void btndeaactive_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["uid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Update UserTbl set IsActive=@Iol where UserId=@usid", con);
            cmd.Parameters.AddWithValue("@usid", Request.QueryString["uid"]);
            cmd.Parameters.AddWithValue("@Iol", false);


            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('Customer Deaactive.')</script>");

            con.Close();
            con.Dispose();
            cmd.Dispose();
        }
    }
}