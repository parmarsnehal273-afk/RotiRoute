using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class deliverypartner_Orderdetails : System.Web.UI.Page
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
    void data()
    {
        mycon();
        if (Request.QueryString["oid"] != null)
        {
            cmd = new SqlCommand("select ot.*,ship.FullName,ship.MobileNo,ct.City,ship.Address,us.UserName,us.Email from OrderTbl as ot left outer join ShippingTbl as ship on ot.ShippingId = ship.ShippingId  left outer join UserTbl as us on ot.UserId = us.UserId left outer join CityTbl as ct on ship.CityId = ct.CityId where ot.OrderId = @oid", con);
            cmd.Parameters.AddWithValue("@oid", Request.QueryString["oid"].ToString());


            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                lblorderid.InnerHtml = ds.Tables[0].Rows[0]["OrderId"].ToString();
                lblname.InnerText = ds.Tables[0].Rows[0]["FullName"].ToString();
                lblmobile.InnerHtml = ds.Tables[0].Rows[0]["MobileNo"].ToString();
                lblcity.InnerHtml = ds.Tables[0].Rows[0]["City"].ToString();
                lbladdress.InnerHtml = ds.Tables[0].Rows[0]["Address"].ToString();
                lblOrdertype.InnerHtml = ds.Tables[0].Rows[0]["OrderType"].ToString();
                lblpaymentType.InnerHtml = ds.Tables[0].Rows[0]["PaymentType"].ToString();
                lbldate.InnerHtml = ds.Tables[0].Rows[0]["OrderDate"].ToString();
                lblpstatus.Text = ds.Tables[0].Rows[0]["Ispaid"].ToString();
                if(Convert.ToBoolean(ds.Tables[0].Rows[0]["Ispaid"])== true)
                {
                    lblpstatus.Text = "Paid";
                    lblpstatus.ForeColor = System.Drawing.Color.Green;
                }
                else
                {
                    lblpstatus.Text = "Unpaid";
                    lblpstatus.ForeColor = System.Drawing.Color.Red;
                }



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



          
           
          grandTotal.InnerHtml = "₹" + GrandTotal.ToString();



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
            data();
            rept();

            if (Request.QueryString["oid"] != null)
            {

                mycon();
                cmd = new SqlCommand("select IsAssign from OrderTbl where OrderId = @oId", con);
                cmd.Parameters.AddWithValue("@oId", Request.QueryString["oid"].ToString());
                int isAssign = Convert.ToInt32(cmd.ExecuteScalar());
                if (isAssign == 1)
                {
                    btnconfirm.Visible = false;
                    btndeliver.Visible = true;
                }
                else
                {
                    btnconfirm.Visible = true;
                    btndeliver.Visible = false;
                }
            }
                  
        }
    }
    protected void btnconfirm_Click(object sender, EventArgs e)
    {
        string oid = Request.QueryString["oid"].ToString();

                         mycon();

    
                        cmd = new SqlCommand("select count(*) from delieverTbl where status = 0", con);
                        int activeOrder = Convert.ToInt32(cmd.ExecuteScalar());

                         if (activeOrder > 0)
                         {
                           Response.Write("<script>alert('You already have one active order. Deliver it first!');window.location ='Orderdetails.aspx?oid=" + oid + "';</script>");
                           con.Close();
                           return;
                          }


                    mycon();
                     
                     cmd = new SqlCommand("select IsAssign from OrderTbl where OrderId = @oId",con);
                     cmd.Parameters.AddWithValue("@oId",oid);
                     int isAssign = Convert.ToInt32(cmd.ExecuteScalar());
                     if (isAssign == 1)
                     {
                         Response.Write("<script>alert('order already accepted');window.location ='Orderdetails.aspx?oid=" + oid + "';</script>");
                         con.Close();
                         return;
                     }
                  

                    mycon();
                    cmd = new SqlCommand("insert into delieverTbl values(@did,@oid,@acceptime,@delivertime,@payment,@status,@entrydate)", con);
                    cmd.Parameters.AddWithValue("@did", Session["dUser"].ToString());
                    cmd.Parameters.AddWithValue("@oid", Request.QueryString["oid"].ToString());
                    cmd.Parameters.AddWithValue("@acceptime", System.DateTime.Now.ToString());
                    cmd.Parameters.AddWithValue("@delivertime", System.DateTime.Now.ToString());
                    cmd.Parameters.AddWithValue("@payment", 0);
                    cmd.Parameters.AddWithValue("@status", 0);
                    cmd.Parameters.AddWithValue("@entrydate", System.DateTime.Now.ToString());

                    cmd.ExecuteNonQuery();

                    mycon();
                    cmd = new SqlCommand("Update OrderTbl set IsAssign=@Ivf where OrderId=@oid", con);
                    cmd.Parameters.AddWithValue("@oid", Request.QueryString["oid"]);
                    cmd.Parameters.AddWithValue("@Ivf", 1);

                    cmd.ExecuteNonQuery();

                  

                    con.Close();
                    con.Dispose();
                    cmd.Dispose();
    }
    protected void btndeliver_Click(object sender, EventArgs e)
    {



          if(Request.QueryString["oid"] != null)
          {
              string oid = Request.QueryString["oid"].ToString();
              string name = "";
              string email = "";
              
             mycon();
             cmd = new SqlCommand("select ot.*,ship.FullName,ship.MobileNo,ct.City ,ship.Address ,us.UserName,us.Email,us.UserId from OrderTbl as ot left outer join ShippingTbl as ship on ot.ShippingId = ship.ShippingId  left outer join UserTbl as us on ot.UserId = us.UserId left outer join CityTbl as ct on ship.CityId = ct.CityId where ot.OrderId = @oid", con);
            cmd.Parameters.AddWithValue("@oid", oid);


            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                name = ds.Tables[0].Rows[0]["UserName"].ToString();
                email = ds.Tables[0].Rows[0]["Email"].ToString();



                Random r = new Random();
                string OTP = r.Next(1000, 9999).ToString();
                Session["userOTP"] = OTP;
                Session["tempUser"] = ds.Tables[0].Rows[0]["UserId"].ToString();


                string EmailTemplate = File.ReadAllText(Server.MapPath("~/EmailTemplate/OTPtemplate.html"));
                EmailTemplate = EmailTemplate.Replace("{{username}}", name);
                EmailTemplate = EmailTemplate.Replace("{{EmailAddress}}", email);
                EmailTemplate = EmailTemplate.Replace("{{otp}}", OTP);
                EmailTemplate = EmailTemplate.Replace("[Year]", DateTime.Now.ToString());


                if (emailsender.SendMail(" Welcome ! your Delivery Partner Account Is Ready", email, EmailTemplate) == true)
                {
                    Response.Write("<script>alert('OTP send successfully.');window.location='/deliverypartner/otpverifydeliveraspx.aspx?oid=" + oid + "';</script>");
                }
                else
                {
                    Response.Write("<script>alert('Invalid OTP .Please try again')</script>");

                }

                con.Close();
                con.Dispose();
                da.Dispose();
                ds.Dispose();
                cmd.Dispose();
            }
           
          }
    }
}