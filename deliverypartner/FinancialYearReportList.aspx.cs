using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class deliverypartner_FinancialYearReportList : System.Web.UI.Page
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
            int currentyear = DateTime.Now.Year;
            if (DateTime.Now.Month < 4)
            {
                currentyear--;
            }
            for (int i = currentyear; i >= 1950; i--)
            {
                string fy = i + "-" + (i + 1);
                dropselectedfinancial.Items.Add(fy);
            }


        }
    }
    protected void btnshow_Click(object sender, EventArgs e)
    {
        string s1 = dropselectedfinancial.Text;
        string[] s2 = s1.Split('-');

        string d1 = "01-April-" + s2[0];
        string d2 = "31-March-" + s2[1];


        string did = Session["dUser"].ToString();
        mycon();
        cmd = new SqlCommand("select ot.*,ct.City,sip.Address,us.UserName,at.City as Area from OrderTbl ot left outer join ShippingTbl  as sip on ot.ShippingId = sip.ShippingId left outer join CityTbl as ct on sip.CityId = ct.CityId left outer join UserTbl as us on ot.UserId = us.UserId left outer join AreaTbl as at on sip.AreaId = at.AreaId where sip.CityId IN (select CityId from DeliverypartnerTbl where UserId = @uid)and ot.OrderStatus = 1 and ot.IsAssign = 0 and OrderDate between @d1 and @d2", con);
        cmd.Parameters.AddWithValue("@uid", did);
        cmd.Parameters.AddWithValue("@d1", d1);
        cmd.Parameters.AddWithValue("@d2", d2);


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
   