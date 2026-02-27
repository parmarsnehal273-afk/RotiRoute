using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_Address : System.Web.UI.Page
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


    void fill()
    {
            mycon();
            if (Session["User"] != null)
            {
                cmd = new SqlCommand("select * from shippingtbleView where UserId=@utid", con);
                cmd.Parameters.AddWithValue("@utid", Session["User"].ToString());


                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {

                    lblName.Text = ds.Tables[0].Rows[0]["FullName"].ToString();
                    lblPhone.Text = ds.Tables[0].Rows[0]["MobileNo"].ToString();
                    lblpin.Text = ds.Tables[0].Rows[0]["Pincode"].ToString();
                    lbllocl.Text = ds.Tables[0].Rows[0]["Locality"].ToString();
                    lbladdres.Text = ds.Tables[0].Rows[0]["Address"].ToString();
                    lblcity.Text = ds.Tables[0].Rows[0]["city"].ToString();
                    lblarea.Text = ds.Tables[0].Rows[0]["Area"].ToString();
                    lblnear.Text = ds.Tables[0].Rows[0]["NearLandMark"].ToString();
                    lbladdresstype.Text = ds.Tables[0].Rows[0]["AddressType"].ToString();


                }

                con.Close();
                con.Dispose();
                da.Dispose();
                ds.Dispose();
                cmd.Dispose();
            }


        }

    }



    protected void Page_Load(object sender, EventArgs e)
    {
         if(!IsPostBack)
         {
             fill();
         }
    }
