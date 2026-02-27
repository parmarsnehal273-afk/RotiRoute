using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class deliverypartner_orderbooking : System.Web.UI.Page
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
        string did = Session["dUser"].ToString();
        mycon();
        cmd = new SqlCommand("select ot.*,ct.City,sip.Address,us.UserName,at.City as Area from OrderTbl ot left outer join ShippingTbl  as sip on ot.ShippingId = sip.ShippingId left outer join CityTbl as ct on sip.CityId = ct.CityId left outer join UserTbl as us on ot.UserId = us.UserId left outer join AreaTbl as at on sip.AreaId = at.AreaId where sip.CityId IN (select CityId from DeliverypartnerTbl where UserId = @uid)and ot.OrderStatus = 1 and ot.IsAssign = 0;", con);
        cmd.Parameters.AddWithValue("@uid", did);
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
            if (Session["dUser"] != null)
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
            cmd = new SqlCommand("Delete OrderTbl where OrderId=@oid", con);
            cmd.Parameters.AddWithValue("@oid", e.CommandArgument.ToString());
            cmd.ExecuteNonQuery();
            con.Close();
            con.Dispose();
            cmd.Dispose();

            fillgrid();
        }
    }
}