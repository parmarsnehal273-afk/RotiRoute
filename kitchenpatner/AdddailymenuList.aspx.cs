using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class kitchenpatner_AdddailymenuList : System.Web.UI.Page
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
            cmd = new SqlCommand("Select ktdt.*,kmt.FoodTitle from kitchenTifinDailyMenuTbl as ktdt inner join kitchenMenuTbl as kmt on ktdt.KitchenMenuid=kmt.kitchenMenuid", con);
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
            fillgrid();
        }
    }
    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Del")
        {
            mycon();
            cmd = new SqlCommand("Delete kitchenTifinDailyMenuTbl where KitchenTifinDailyMenuId=@ktdmid", con);
            cmd.Parameters.AddWithValue("@ktdmid", e.CommandArgument.ToString());
            cmd.ExecuteNonQuery();
            con.Close();
            con.Dispose();
            cmd.Dispose();
            cmd.Dispose();
            fillgrid();
        }
    }
}