using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_orderprocess1 : System.Web.UI.Page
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
        
        double GrandTotal = 0, Discount, NetTotal;
        int kid = 0;

        if (Session["cartKitchen"] != null)
        {
            kid = Convert.ToInt32(Session["cartKitchen"].ToString());
        }
        mycon();
        cmd = new SqlCommand("Select * from CartTblView Where UserId = @ktcid and KitchenId=@kid", con);
        cmd.Parameters.AddWithValue("@ktcid", Session["User"].ToString());
        cmd.Parameters.AddWithValue("@kid", kid); 
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {

          
            Rptcart.DataSource = ds;
            Rptcart.DataBind();



            lblKitchenName.InnerHtml = ds.Tables[0].Rows[0]["Kitchenname"].ToString();

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                GrandTotal += Convert.ToDouble(ds.Tables[0].Rows[i]["Total"].ToString());
            }




            Discount = GrandTotal * 5 / 100;
            NetTotal = GrandTotal - Discount;
            lblGrandTotal.InnerHtml = GrandTotal.ToString();
            lblDiscount.InnerHtml = "-₹" + Discount;
            lblNetTotal.InnerHtml = "₹" + NetTotal;
            lblDiscount2.InnerHtml = "₹" + Discount;
        }
      
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();


        /*   else
           {
               Response.Redirect("~/client/login.aspx");
           }*/

    }


      
    void lbl()
    {
        mycon();
        if (Session["User"] != null)
        {
            cmd = new SqlCommand("select * from shippingtbleView where UserId=@utid", con);
            cmd.Parameters.AddWithValue("@utid", Session["User"].ToString());
        }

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


    void fill()
    {

        double GrandTotal = 0, Discount, NetTotal;
        int kid = 0;

        if (Session["cartKitchen"] != null)
        {
            kid = Convert.ToInt32(Session["cartKitchen"].ToString());
        }
        mycon();
        cmd = new SqlCommand("Select * from CartTblView Where UserId = @ktcid and KitchenId=@kid", con);
        cmd.Parameters.AddWithValue("@ktcid", Session["User"].ToString());
        cmd.Parameters.AddWithValue("@kid", kid);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);


        for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
        {
            GrandTotal += Convert.ToDouble(ds.Tables[0].Rows[i]["Total"].ToString());
        }




        Discount = GrandTotal * 5 / 100;
        NetTotal = GrandTotal - Discount;
        lblGrandTotal.InnerHtml = GrandTotal.ToString();
        lblDiscount.InnerHtml = "-₹" + Discount;
        lblNetTotal.InnerHtml = "₹" + NetTotal;
        lblDiscount2.InnerHtml = "₹" + Discount;


    }
  
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            fillrept();
            lbl();
             
           
        }
    }

    protected void repeter2_Itemcommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "updatecart")
        {

            TextBox qty1 = e.Item.FindControl("txtqty1") as TextBox;

            if (Session["User"] == null && Request.QueryString["SubCatId"] != null)
            {
                Response.Redirect("/client/login.aspx");
            }
            else
            {
                string MenuId = e.CommandArgument.ToString();
                mycon();



                mycon();
                cmd = new SqlCommand("Select * from CartTblView Where UserId = @ktcid and kitchenMenuid=@mid", con);
                cmd.Parameters.AddWithValue("@ktcid", Session["User"].ToString());
                cmd.Parameters.AddWithValue("@mid", MenuId);
                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    cmd = new SqlCommand("update CartTblView set Qty=@Qty where userid=@uid and kitchenMenuid=@mtid", con);

                    cmd.Parameters.AddWithValue("@Qty", qty1.Text);
                 
                    cmd.Parameters.AddWithValue("@uid", Session["User"].ToString());
                    cmd.Parameters.AddWithValue("@mtid", MenuId);
                    Response.Write("<script>alert('update')</script>");
                    cmd.ExecuteNonQuery();




                    fillrept();
                }
            }



        }


    }

 
}