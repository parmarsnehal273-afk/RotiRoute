using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_subcategoryaspx : System.Web.UI.Page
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
        mycon();
        if (Request.QueryString["CatId"] != null)
        {
            cmd = new SqlCommand("Select * from SubCategoryTbl Where CategoryId=@cid", con);
            cmd.Parameters.AddWithValue("@cid", Request.QueryString["CatId"].ToString());
        }
        else
        {
            cmd = new SqlCommand("Select * from SubCategoryTbl", con);
        }
        
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        rptMenu.DataSource = ds;
        rptMenu.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            fillgrid();
            
        }
    }
   
}