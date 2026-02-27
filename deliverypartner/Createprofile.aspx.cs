using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class deliverypartner_Createprofile : System.Web.UI.Page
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


    void data()
    {
        if(Session["dUser"] != null)
        {

            mycon();
            cmd = new SqlCommand("select dt.*,us.UserName,us.Email,us.Mobile from DeliverypartnerTbl as dt left outer join UserTbl as us on dt.UserId = us.UserId where dt.UserId = @utid", con);
           cmd.Parameters.AddWithValue("@utid", Session["dUser"].ToString());
         
        
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                Imageprofile.ImageUrl = ds.Tables[0].Rows[0]["ProfileImage"].ToString();
                lblname.InnerHtml = ds.Tables[0].Rows[0]["UserName"].ToString();
                lblemail.InnerHtml = ds.Tables[0].Rows[0]["Email"].ToString();
                lblmobile.InnerHtml = ds.Tables[0].Rows[0]["Mobile"].ToString();
                lblvehical.InnerHtml = ds.Tables[0].Rows[0]["VehicleNumber"].ToString();
                lbldate.InnerHtml = ds.Tables[0].Rows[0]["EntryDate"].ToString();



            }

            con.Close();
            con.Dispose();
            da.Dispose();
            ds.Dispose();
            cmd.Dispose();
        
        }
    }


    void rept()
    {

        double GrandTotal = 0;


        if (Session["dUser"] != null)
        {
            mycon();

            cmd = new SqlCommand("select * from delieverTbl where deliverypartnerId=@dpid", con);
            cmd.Parameters.AddWithValue("@dpid", Session["dUser"].ToString());

            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                GrandTotal += Convert.ToDouble(ds.Tables[0].Rows[i]["Payment"].ToString());
            }


            lblerning.InnerHtml = GrandTotal.ToString();


            con.Close();
            con.Dispose();
            da.Dispose();
            ds.Dispose();
            cmd.Dispose();

        }
    }

    void data1()
    {

        if (Session["dUser"] != null)
        {
            mycon();
            cmd = new SqlCommand("select count(*) from delieverTbl where DeliveryPartnerId=@dpid and status=1 ", con);
            cmd.Parameters.AddWithValue("@dpid", Session["dUser"].ToString());
            totaldeliveris.InnerHtml = cmd.ExecuteScalar().ToString();


            cmd = new SqlCommand("select count(*) from delieverTbl where DeliveryPartnerId=@dpid and status=0 ", con);
            cmd.Parameters.AddWithValue("@dpid", Session["dUser"].ToString());
            pendingorder.InnerHtml = cmd.ExecuteScalar().ToString();


            con.Close();
            con.Dispose();
            cmd.Dispose();
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
       if (!IsPostBack)
       {
           data();
           rept();
           data1();
       }
    }
   
   
   
}