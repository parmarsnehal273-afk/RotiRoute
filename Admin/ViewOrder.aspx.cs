using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_ViewOrder : System.Web.UI.Page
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
        if (Request.QueryString["oid"] != null)
        {
            cmd = new SqlCommand("select * from orderTblView where OrderId=@odid", con);
            cmd.Parameters.AddWithValue("@odid", Request.QueryString["oid"].ToString());

            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                lblorderid.InnerHtml = ds.Tables[0].Rows[0]["OrderId"].ToString();
                lblorderdate.InnerHtml = ds.Tables[0].Rows[0]["OrderDate"].ToString();
                lblpayment.InnerHtml = ds.Tables[0].Rows[0]["PaymentType"].ToString();

                lblispaid.Text = ds.Tables[0].Rows[0]["Ispaid"].ToString();

                if (Convert.ToBoolean(ds.Tables[0].Rows[0]["Ispaid"]) == true)
                {
                    lblispaid.Text = "paid";
                    lblispaid.ForeColor = System.Drawing.Color.Green;
                }
                else
                {
                    lblispaid.Text = "unpaid";
                    lblispaid.ForeColor = System.Drawing.Color.Red;

                }

                lblname.InnerHtml = ds.Tables[0].Rows[0]["UserName"].ToString();
                lblmobile.InnerHtml = ds.Tables[0].Rows[0]["Mobile"].ToString();
                lblEmail.InnerHtml = ds.Tables[0].Rows[0]["Email"].ToString();
                lbladdress.InnerHtml = ds.Tables[0].Rows[0]["Address"].ToString();
                lblcity.InnerHtml = ds.Tables[0].Rows[0]["City"].ToString();
                lblarea.InnerHtml = ds.Tables[0].Rows[0]["Area"].ToString();
                lbladdresstype.InnerHtml = ds.Tables[0].Rows[0]["AddressType"].ToString();
                lblpincode.InnerHtml = ds.Tables[0].Rows[0]["Pincode"].ToString();

                lblorderstatus.InnerHtml = ds.Tables[0].Rows[0]["OrderStatus"].ToString();

                if (Convert.ToInt32(ds.Tables[0].Rows[0]["OrderStatus"]) == 0)
                {
                    lblorderstatus.InnerHtml = "Pending";
                    lblorderstatus.Style["color"] = "OrangeRed";
                }
                else if (Convert.ToInt32(ds.Tables[0].Rows[0]["OrderStatus"]) == 1)
                {
                    lblorderstatus.InnerHtml = "Cofirmed";
                    lblorderstatus.Style["color"] = "Green";
                }
                else if (Convert.ToInt32(ds.Tables[0].Rows[0]["OrderStatus"]) == 2)
                {
                    lblorderstatus.InnerHtml = "Delivered";
                    lblorderstatus.Style["color"] = "Blue";
                }
                else if (Convert.ToInt32(ds.Tables[0].Rows[0]["OrderStatus"]) == 3)
                {
                    lblorderstatus.InnerHtml = "Cancelled";
                    lblorderstatus.Style["color"] = "Red";
                }

                lblgradtotal.InnerHtml = ds.Tables[0].Rows[0]["totalamount"].ToString();

            }
            con.Close();
            con.Dispose();
            da.Dispose();
            ds.Dispose();
            cmd.Dispose();
        }


    }
    void fgrid()
    {
        mycon();
        if (Request.QueryString["oid"] != null)
        {
            cmd = new SqlCommand("select pt.*,ot.Ispaid from PaymentTbl as pt left outer join OrderTbl as ot on ot.OrderId = pt.OrderId where ot.OrderId=@odid", con);
            cmd.Parameters.AddWithValue("@odid", Request.QueryString["oid"].ToString());

            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                ds.Tables[0].Rows[0]["Ispaid"].ToString();

                if (Convert.ToBoolean(ds.Tables[0].Rows[0]["Ispaid"]) == true)
                {
                    pnlPayment.Visible = true;
                    
                    lbltransactionno.InnerHtml = ds.Tables[0].Rows[0]["TransactionNo"].ToString();
                    lbltransactiondate.InnerHtml = ds.Tables[0].Rows[0]["TransactionDate"].ToString();
                    Imgscreenshoot.ImageUrl = ds.Tables[0].Rows[0]["ScreenShoot"].ToString();
                    lblMobilee.InnerHtml = ds.Tables[0].Rows[0]["Mobile"].ToString();
                    lblamount.InnerHtml = ds.Tables[0].Rows[0]["Amount"].ToString();
                }
                else
                {
                    
                    pnlPayment.Visible = false;

                }
            }
            else
            {
                pnlPayment.Visible = false;
                

            }

            /*if (ds.Tables[0].Rows.Count > 0)
            {
                lbltransactionno.InnerHtml = ds.Tables[0].Rows[0]["TransactionNo"].ToString();
                lbltransactiondate.InnerHtml = ds.Tables[0].Rows[0]["TransactionDate"].ToString();
                Imgscreenshoot.ImageUrl = ds.Tables[0].Rows[0]["ScreenShoot"].ToString(); 
             }*/

            con.Close();
            con.Dispose();
            da.Dispose();
            ds.Dispose();
            cmd.Dispose();
        }
    }
    void rpt1()
    {

        mycon();

        if (Request.QueryString["oid"] != null)
        {

            cmd = new SqlCommand("select * from TiffinorderDetailview where OrderId=@odid", con);
            cmd.Parameters.AddWithValue("@odid", Request.QueryString["oid"].ToString());

            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                Panel1.Visible = true;
                Panel2.Visible = false;
            }

            rpttifin.DataSource = ds;
            rpttifin.DataBind();
            con.Close();
            con.Dispose();
            da.Dispose();
            ds.Dispose();
            cmd.Dispose();
        }
    }
    void rpt2()
    {
        mycon();

        if (Request.QueryString["oid"] != null)
        {
            cmd = new SqlCommand("select * from Instaorderview where OrderId=@odid", con);
            cmd.Parameters.AddWithValue("@odid", Request.QueryString["oid"].ToString());

            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                Panel1.Visible = false;
                Panel2.Visible = true;
            }

            rptInsta.DataSource = ds;
            rptInsta.DataBind();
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
            fillgrid();
            rpt1();
            rpt2();
            fgrid();
            

        }
    }
}