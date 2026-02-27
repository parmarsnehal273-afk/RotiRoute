using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class deliverypartner_mobileorder : System.Web.UI.Page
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

    void fillgrid()
    {
        string did = Session["dUser"].ToString();
        mycon();
        cmd = new SqlCommand("select ot.*,us.Mobile from OrderTbl as ot left outer join UserTbl as us on ot.UserId = us.UserId", con);
      
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        GridView1.DataSource = ds;
        GridView1.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if(!IsPostBack)
        {
            if (Session["dUser"] != null)
            {
                fillgrid();
            }
        }
    }

    protected void btnshow_Click(object sender, EventArgs e)
    {
      
        mycon();
        cmd = new SqlCommand("select ot.*,us.Mobile from OrderTbl as ot left outer join UserTbl as us on ot.UserId = us.UserId where us.Mobile  = @mbo ", con);
        cmd.Parameters.AddWithValue("@mbo", textmobile.Text);
      

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        GridView1.DataSource = ds;
        GridView1.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
    }
}