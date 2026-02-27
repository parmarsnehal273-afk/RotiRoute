using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_shipping : System.Web.UI.Page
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
        Repeater1.DataSource = ds;
        Repeater1.DataBind();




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



        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();






    }


    void drop()
    {


        mycon();
        cmd = new SqlCommand("Select * from CityTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        dropcity.DataSource = ds;
        dropcity.DataTextField = "City";
        dropcity.DataValueField = "CityId";
        dropcity.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
        dropcity.Items.Insert(0, "-----SELECT CITY-----");
        dropcity.Items[0].Value = "";

    }


    void drop1()
    {


        mycon();
        cmd = new SqlCommand("Select * from AreaTbl where CityId=@cid", con);
        cmd.Parameters.AddWithValue("@cid", dropcity.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        dropArea.DataSource = ds;
        dropArea.DataTextField = "City";
        dropArea.DataValueField = "CityId";
        dropArea.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
        dropArea.Items.Insert(0, "-----SELECT AREA-----");
        dropArea.Items[0].Value = "";

    }



    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            fillrept();

            drop();

            CheckShippingData();

            repet();

            show();
            data();
            data2();







        }
    }
    protected void dropcity_SelectedIndexChanged(object sender, EventArgs e)
    {
        drop1();
    }


    void CheckShippingData()
    {
        mycon();
        cmd = new SqlCommand("select * from ShippingTbl where UserId=@uid", con);
        cmd.Parameters.AddWithValue("@uid", Session["User"].ToString());

        /*  int count = Convert.ToInt32(cmd.ExecuteScalar());*/

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);



        if (ds.Tables[0].Rows.Count > 0)
        {

            Panel1.Visible = true;
            Panel2.Visible = false;
        }
        else
        {

            Panel1.Visible = false;
            Panel2.Visible = true;
        }

        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
    }


    void show()
    {
        if (Request.QueryString["sid"] != null && Session["User"] != null)
        {
            mycon();
            cmd = new SqlCommand("select * from ShippingTbl where UserId=@uid and ShippingId=@shipid", con);
            cmd.Parameters.AddWithValue("@uid", Session["User"].ToString());
            cmd.Parameters.AddWithValue("@shipid", Request.QueryString["sid"].ToString());

            /*  int count = Convert.ToInt32(cmd.ExecuteScalar());*/

            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);



            if (ds.Tables[0].Rows.Count > 0)
            {

                Panel1.Visible = false;
                Panel2.Visible = true;
            }
            else
            {

                Panel1.Visible = true;
                Panel2.Visible = false;
            }

            con.Close();
            con.Dispose();
            da.Dispose();
            ds.Dispose();
            cmd.Dispose();
        }
    }


    void repet()
    {
        mycon();
        if (Session["User"] != null)
        {
            cmd = new SqlCommand("select * from ShippingTbl where UserId=@utid", con);
            cmd.Parameters.AddWithValue("@utid", Session["User"].ToString());

        }
        else
        {
            cmd = new SqlCommand("Select * from ShippingTbl", con);
        }
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        Repeater2.DataSource = ds;
        Repeater2.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();




    }

    void data()
    {
        if (Session["User"] != null)
        {
            mycon();

            cmd = new SqlCommand("select * from UserTbl where UserId=@tid", con);
            cmd.Parameters.AddWithValue("@tid", Session["User"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);

            textmobile.Text = ds.Tables[0].Rows[0]["Mobile"].ToString();

            con.Close();
            con.Dispose();
            da.Dispose();
            ds.Dispose();
            cmd.Dispose();
        }


    }


    void data2()
    {
        if (Request.QueryString["sid"] != null)
        {

            btnsave.Text = "Update";
            mycon();



            cmd = new SqlCommand("select * from ShippingTbl where ShippingId=@shippid ", con);
            cmd.Parameters.AddWithValue("@shippid", Request.QueryString["sid"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);

            textname.Text = ds.Tables[0].Rows[0]["FullName"].ToString();
            Textalter.Text = ds.Tables[0].Rows[0]["AlternateMobileNo"].ToString();
            Pincode.Text = ds.Tables[0].Rows[0]["Pincode"].ToString();
            Textloc.Text = ds.Tables[0].Rows[0]["Locality"].ToString();
            TextAddress.Text = ds.Tables[0].Rows[0]["Address"].ToString();

             dropcity.Text = ds.Tables[0].Rows[0]["CityId"].ToString();
            string AreaId = ds.Tables[0].Rows[0]["AreaId"].ToString();

            Textnear.Text = ds.Tables[0].Rows[0]["NearLandMark"].ToString();
            DropAddrestype.Text = ds.Tables[0].Rows[0]["AddressType"].ToString();


            con.Close();
            con.Dispose();
            da.Dispose();
            ds.Dispose();
            cmd.Dispose();
            drop1();
            dropArea.Text = AreaId;
        }

    }


    /* void rpt()
    {
        if (Request.QueryString["shippingid"] != null)
        {

            mycon();
            cmd = new SqlCommand("select * from ShippingTbl where UserId=@uid and ShippingId=@ship", con);
            cmd.Parameters.AddWithValue("@uid", Session["User"].ToString());
            cmd.Parameters.AddWithValue("@ship", Request.QueryString["shippingid"].ToString());

            /*  int count = Convert.ToInt32(cmd.ExecuteScalar());*/

    /*    da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);



        if (ds.Tables[0].Rows.Count > 0)
        {

            Panel1.Visible = true;
            Panel2.Visible = false;
        }
        else
        {

            Panel1.Visible = false;
            Panel2.Visible = true;
        }

        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();

    }
}*/


    protected void btnsave_Click(object sender, EventArgs e)
    {




      


        // ===== UPDATE =====
        if (Session["User"] != null)
        {

            if (Request.QueryString["sid"] != null)
            {



                mycon();

                cmd = new SqlCommand("Select * from ShippingTbl where UserId=@tid and ShippingId=@ship", con);
                cmd.Parameters.AddWithValue("@tid", Session["User"].ToString());
                cmd.Parameters.AddWithValue("@ship", Request.QueryString["sid"].ToString());


                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);


                if (ds.Tables[0].Rows.Count > 0)
                {

                    mycon();

                    cmd = new SqlCommand("update ShippingTbl set FullName=@name,MobileNo=@mobe,AlternateMobileNo=@altrmb,Pincode=@pincode,Locality=@localcity,Address=@addreess,CityId=@ctid,AreaId=@arid,NearLandMark=@nammark,AddressType=@atdty where UserId=@uid and ShippingId=@ship", con);

                    cmd.Parameters.AddWithValue("@name", textname.Text);
                    cmd.Parameters.AddWithValue("@mobe", textmobile.Text);
                    cmd.Parameters.AddWithValue("@altrmb", Textalter.Text);
                    cmd.Parameters.AddWithValue("@pincode", Pincode.Text);
                    cmd.Parameters.AddWithValue("@localcity", Textloc.Text);
                    cmd.Parameters.AddWithValue("@addreess", TextAddress.Text);
                    cmd.Parameters.AddWithValue("@ctid", dropcity.Text);
                    cmd.Parameters.AddWithValue("@arid", dropArea.Text);
                    cmd.Parameters.AddWithValue("@nammark", Textnear.Text);
                    cmd.Parameters.AddWithValue("@atdty", DropAddrestype.Text);
                    cmd.Parameters.AddWithValue("@uid", Session["User"].ToString());
                    cmd.Parameters.AddWithValue("@ship", Request.QueryString["sid"].ToString());

                    Panel1.Visible = true;
                    Panel2.Visible = false;
                    cmd.ExecuteNonQuery();
                    CheckShippingData();
                    con.Close();
                    cmd.Dispose();
                    cmd.Dispose();

                    Response.Write("<script>alert('update data successfully store ')</script>");


                }
               
            }
            else
            {
                // ===== INSERT =====

                mycon();
                cmd = new SqlCommand(
                "insert into ShippingTbl values(@uid,@name,@mob,@alt,@pin,@loc,@add,@cid,@aid,@near,@type,@date,@def)", con);

                cmd.Parameters.AddWithValue("@uid", Session["User"].ToString());
                cmd.Parameters.AddWithValue("@name", textname.Text);
                cmd.Parameters.AddWithValue("@mob", textmobile.Text);
                cmd.Parameters.AddWithValue("@alt", Textalter.Text);
                cmd.Parameters.AddWithValue("@pin", Pincode.Text);
                cmd.Parameters.AddWithValue("@loc", Textloc.Text);
                cmd.Parameters.AddWithValue("@add", TextAddress.Text);
                cmd.Parameters.AddWithValue("@cid", dropcity.Text);
                cmd.Parameters.AddWithValue("@aid", dropArea.Text);
                cmd.Parameters.AddWithValue("@near", Textnear.Text);
                cmd.Parameters.AddWithValue("@type", DropAddrestype.Text);
                cmd.Parameters.AddWithValue("@date", DateTime.Now);
                cmd.Parameters.AddWithValue("@def", 1);

                Panel1.Visible = true;
                Panel2.Visible = false;

                cmd.ExecuteNonQuery();
                CheckShippingData();
                Response.Write("<script>alert('Insert Data Successfully.')</script>");
                repet();
                con.Close();
                cmd.Dispose();
                cmd.Dispose();
            }
        }
        else
        {
            Response.Redirect("~/client/login.aspx");
        }
    }
   
    protected void btnCencle_Click(object sender, EventArgs e)
    {
      /*  if (Request.QueryString["sid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Delete from ShippingTbl where ShippingId=@kid", con);
            cmd.Parameters.AddWithValue("@kid", Request.QueryString["sid"].ToString());
            cmd.ExecuteNonQuery();
            data2();
            con.Close();
            con.Dispose();
            cmd.Dispose();
            cmd.Dispose();
          

        }*/


     
      
    }
    protected void Repeater2_ItemCommand(object source, RepeaterCommandEventArgs e)
    {

        Response.Write("<script>alert('are you want to delete this data')</script>");

       if(e.CommandName == "del")
       {
           mycon();
           cmd = new SqlCommand("Delete ShippingTbl where ShippingId=@sid", con);
           cmd.Parameters.AddWithValue("@sid", e.CommandArgument.ToString());

           Panel1.Visible = false;
           Panel2.Visible = true;
           cmd.ExecuteNonQuery();

         
           CheckShippingData();
           con.Close();
           con.Dispose();
           cmd.Dispose();
           cmd.Dispose();
           repet();
           
       }
    }
    protected void btnreset_Click(object sender, EventArgs e)
    {
        textname.Text = "";
        Textalter.Text = "";
        Pincode.Text = "";
        Textloc.Text = "";
        TextAddress.Text = "";
        dropcity.Text = "";
        dropArea.Text = "";
        Textnear.Text = "";
        
    }
}




















