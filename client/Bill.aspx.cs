using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_Bill : System.Web.UI.Page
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

    void shippingdata()
    {
        if (Session["User"] == null)
        {
            Response.Redirect("~/client/login.aspx");
            return;
        }
        else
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

                    lblname.InnerHtml = ds.Tables[0].Rows[0]["FullName"].ToString();
                    lblmobile.InnerHtml = ds.Tables[0].Rows[0]["MobileNo"].ToString();
                    lbladdress.InnerHtml = ds.Tables[0].Rows[0]["Address"].ToString();



                }

                con.Close();
                con.Dispose();
                da.Dispose();
                ds.Dispose();
                cmd.Dispose();
            }

            }
        }
    


        void fillgrid()
    {
        mycon();
        if (Request.QueryString["oid"] != null)
        {
            cmd = new SqlCommand("select * from OrderTbl where OrderId=@odid", con);
            cmd.Parameters.AddWithValue("@odid", Request.QueryString["oid"].ToString());

            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                lblorderid.InnerHtml = ds.Tables[0].Rows[0]["OrderId"].ToString();
                orderDate.InnerHtml = ds.Tables[0].Rows[0]["OrderDate"].ToString();
                paid.InnerHtml = ds.Tables[0].Rows[0]["Ispaid"].ToString();

                if(Convert.ToBoolean(ds.Tables[0].Rows[0]["Ispaid"]) == true)
                {
                    paid.InnerText = "paid";
                }
                else
                {
                    paid.InnerText = "unpaid";
                }
            }
          }
    }


        void rept()
        {

            double GrandTotal = 0, Discount, NetTotal;
           
             mycon();
             if (Request.QueryString["oid"] != null)
             {
                 cmd = new SqlCommand("select * from InstaorderView where OrderId=@odid", con);
                 cmd.Parameters.AddWithValue("@odid", Request.QueryString["oid"].ToString());

                 da = new SqlDataAdapter(cmd);
                 ds = new DataSet();
                 da.Fill(ds);

                 for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                 {
                     GrandTotal += Convert.ToDouble(ds.Tables[0].Rows[i]["Totalamount"].ToString());
                 }




                 Discount = GrandTotal * 5 / 100;
                 NetTotal = GrandTotal - Discount;
                 subTotal.InnerHtml = GrandTotal.ToString();
                 gst.InnerHtml = "₹" + Discount;
                 grandTotal.InnerHtml = "₹" + NetTotal;
               


                 Repeater1.DataSource = ds;
                 Repeater1.DataBind();
                 con.Close();
                 con.Dispose();
                 da.Dispose();
                 ds.Dispose();
                 cmd.Dispose();
             }

        }
    protected void Page_Load(object sender, EventArgs e)
    {
        if(!IsPostBack)
        {
            shippingdata();
            fillgrid();
            rept();

        }
    }
}