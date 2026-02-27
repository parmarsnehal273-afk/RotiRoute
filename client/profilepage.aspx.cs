using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_profilepage : System.Web.UI.Page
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

    void apt()
    {
       
            mycon();
            cmd = new SqlCommand("select * from UserTbl where UserId=@id", con);
            cmd.Parameters.AddWithValue("@id", Session["User"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);


            textname.Text = ds.Tables[0].Rows[0]["UserName"].ToString();
            Txtemail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
            Txtmob.Text = ds.Tables[0].Rows[0]["Mobile"].ToString();
           
          

            con.Close();
            con.Dispose();
            cmd.Dispose();
            ds.Dispose();
            da.Dispose();
           


        
    
        }
    


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            apt();
        }
    }
}