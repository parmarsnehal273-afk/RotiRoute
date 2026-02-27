using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_Default : System.Web.UI.Page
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
    void fillrept()
    {
        
            if (Request.QueryString["FoodType"] != null &&
                        Request.QueryString["CatId"] != null &&
                        Request.QueryString["SubCatId"] != null)
            {


                mycon();
                cmd = new SqlCommand("Select KitchenId,UserId, Kitchenname, KitchenLogo from KitchenPartnerTbl Where  UserId IN (SELECT kitchenId FROM kitchenMenuTbl WHERE Foodtypeid = @Foodid and CategoryId = @cid  and SubCategoryId = @subid )", con);
                cmd.Parameters.AddWithValue("@Foodid", Request.QueryString["FoodType"].ToString());
                cmd.Parameters.AddWithValue("@cid", Request.QueryString["CatId"].ToString());
                cmd.Parameters.AddWithValue("@subid", Request.QueryString["SubCatId"].ToString());
                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);
                Rptmenuin.DataSource = ds;
                Rptmenuin.DataBind();
                con.Close();
                con.Dispose();
                da.Dispose();
                ds.Dispose();
                cmd.Dispose();
            }

        
    }
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            fillrept();
        }
    }


}
