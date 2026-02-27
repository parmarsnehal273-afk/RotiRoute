using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class kitchenpatner_AddtiffenservicesList : System.Web.UI.Page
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
    void fillgrid()
    {
        mycon();
        cmd = new SqlCommand("Select * from KitchenMenuView Where kitchenId=@kid", con);
        cmd.Parameters.AddWithValue("@kid", Session["KUser"].ToString());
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
        if (!IsPostBack)
        {
            if (Session["KUser"] != null)
            {
                fillgrid();

            }
          
        }
    }
    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Del")
        {
            mycon();
            cmd = new SqlCommand("Delete kitchenMenuTbl where kitchenMenuid=@kmid", con);
            cmd.Parameters.AddWithValue("@kmid", e.CommandArgument.ToString());
            cmd.ExecuteNonQuery();
            con.Close();
            con.Dispose();
            cmd.Dispose();
           
            fillgrid();
        }
    }
}