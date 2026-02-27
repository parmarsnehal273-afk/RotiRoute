using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class kitchenpatner_ViewOrder : System.Web.UI.Page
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
    /*void drop1()
    {
        mycon();
        cmd = new SqlCommand("Select * from OrderTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        dropstatus.DataSource = ds;
        dropstatus.DataTextField = "OrderStatus";
        dropstatus.DataValueField = "OrderId";
        dropstatus.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
        dropstatus.Items.Insert(0, "----SELECT STATUS-----");
        dropstatus.Items[0].Value = "";
    }*/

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
                    lblispaid.Text="paid";
                    lblispaid.ForeColor = System.Drawing.Color.Green;
                }
                else
                {
                    lblispaid.Text="unpaid";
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

                dropstatus.Text = ds.Tables[0].Rows[0]["OrderStatus"].ToString();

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
                    btnApproved.Visible = true;
                    
                      lbltransactionno.InnerHtml = ds.Tables[0].Rows[0]["TransactionNo"].ToString();
                      lbltransactiondate.InnerHtml = ds.Tables[0].Rows[0]["TransactionDate"].ToString();
                      Imgscreenshoot.ImageUrl = ds.Tables[0].Rows[0]["ScreenShoot"].ToString();
                      lblMobilee.InnerHtml = ds.Tables[0].Rows[0]["Mobile"].ToString();
                      lblamount.InnerHtml = ds.Tables[0].Rows[0]["Amount"].ToString();
                }
                else
                {
                    btnApproved.Visible = false;
                    pnlPayment.Visible = false;

                }
            }
            else
            {
                pnlPayment.Visible = false;
                btnApproved.Visible = false;
                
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
            cmd = new SqlCommand("select * from InstaorderView where OrderId=@odid", con);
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
    void Editdata()
    {
        if (Request.QueryString["oid"] != null)
        {
            
            mycon();
            cmd = new SqlCommand("select * from orderTblView where OrderId=@odid", con);
            cmd.Parameters.AddWithValue("@odid", Request.QueryString["oid"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);


            dropstatus.Text = ds.Tables[0].Rows[0]["OrderStatus"].ToString();
           
            con.Close();
            con.Dispose();
            cmd.Dispose();
            ds.Dispose();
            da.Dispose();
            

        }
    }
    void Edata()
    {
        if (Request.QueryString["oid"] != null)
        {

            mycon();
            cmd = new SqlCommand("select pt.*,ot.OrderId from PaymentTbl as pt left outer join OrderTbl as ot on pt.OrderId = ot.OrderId where ot.OrderId = @odid", con);
            cmd.Parameters.AddWithValue("@odid", Request.QueryString["oid"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);

            con.Close();
            con.Dispose();
            cmd.Dispose();
            ds.Dispose();
            da.Dispose();


        }
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            fillgrid();
            rpt1();
            rpt2();

            Editdata();
            fgrid();
            Edata();
            //drop1();
            
        }
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["oid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Update orderTblView set OrderStatus=@osid where OrderId=@odid", con);
            cmd.Parameters.AddWithValue("@odid", Request.QueryString["oid"]);


            cmd.Parameters.AddWithValue("@osid", dropstatus.Text);
           
            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('Orderstatus updated successfully.')</script>");


            con.Close();
            con.Dispose();
            cmd.Dispose();

           

        }
    }


    protected void btnApproved_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["oid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Update PaymentTbl set IsApproved=@IAV where OrderId=@odid", con);
            cmd.Parameters.AddWithValue("@odid", Request.QueryString["oid"]);


            cmd.Parameters.AddWithValue("@IAV", true);

            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('✅ Payment Approved successfully.')</script>");


            con.Close();
            con.Dispose();
            cmd.Dispose();



        }
    }
}