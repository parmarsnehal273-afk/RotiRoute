using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class deliverypartner_otpverifydeliveraspx : System.Web.UI.Page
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

    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void LinkButton1_Click(object sender, EventArgs e)
    {
        string enteredOTP = txtOTP.Text.Trim();

        if (Session["userOTP"] != null)
        {
            string originalOTP = Session["userOTP"].ToString();

            if (enteredOTP == originalOTP)
            {

                mycon();
                cmd = new SqlCommand("Update delieverTbl set DeliverTime=@Ivf,Payment=@fgg,Status=@abc where OrderId=@oid", con);
                cmd.Parameters.AddWithValue("@oid", Request.QueryString["oid"]);
                cmd.Parameters.AddWithValue("@Ivf", System.DateTime.Now.ToString());
                cmd.Parameters.AddWithValue("@fgg", 40);
                cmd.Parameters.AddWithValue("@abc",1);


                cmd.ExecuteNonQuery();

                con.Close();

                mycon();
                cmd = new SqlCommand("Update OrderTbl set OrderStatus=@Ivf where OrderId=@oid", con);
                cmd.Parameters.AddWithValue("@oid", Request.QueryString["oid"]);
                cmd.Parameters.AddWithValue("@Ivf", 2);

                cmd.ExecuteNonQuery();

                con.Close();


                

                string name = "";
                string email = "";
                


                mycon();
                cmd = new SqlCommand("select ot.*,ktp.Kitchenname,dp.DeliverTime,ship.FullName,us.Email,us.UserName  from OrderTbl as ot left outer join KitchenPartnerTbl as ktp on ot.KitchenId = ktp.KitchenId left outer join delieverTbl as dp on ot.OrderId = dp.OrderId left outer join ShippingTbl as ship on ot.ShippingId = ship.ShippingId left outer join UserTbl as us on ship.UserId = us.UserId where ot.OrderId = @oid", con);
                cmd.Parameters.AddWithValue("@oid", Request.QueryString["oid"].ToString());


                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);

              
                if (ds.Tables[0].Rows.Count > 0)
                {
                    name = ds.Tables[0].Rows[0]["UserName"].ToString();
                    email = ds.Tables[0].Rows[0]["Email"].ToString();
                }


                string EmailTemplate = File.ReadAllText(Server.MapPath("~/EmailTemplate/orderdeliver.html"));
                EmailTemplate = EmailTemplate.Replace("{{username}}", name);
                EmailTemplate = EmailTemplate.Replace("{{EmailAddress}}", email);
                EmailTemplate = EmailTemplate.Replace("{{orderid}}", ds.Tables[0].Rows[0]["OrderId"].ToString());
                EmailTemplate = EmailTemplate.Replace("{{kitchenname}}", ds.Tables[0].Rows[0]["Kitchenname"].ToString());
                EmailTemplate = EmailTemplate.Replace("{{deliverTime}}", ds.Tables[0].Rows[0]["DeliverTime"].ToString());
                EmailTemplate = EmailTemplate.Replace("{{Total}}", ds.Tables[0].Rows[0]["totalamount"].ToString());
                 EmailTemplate = EmailTemplate.Replace("[Year]", DateTime.Now.ToString());


                if (emailsender.SendMail(" Welcome ! your Delivery Partner Account Is Ready", email, EmailTemplate) == true)
                {
                    Response.Write("<script>alert('order deliver successfully.');window.location='/deliverypartner/otpverifydeliveraspx.aspx';</script>");
                }
                else
                {
                    
                    Response.Write("<script>alert('order is not deliver')</script>");





                }

                con.Close();
                con.Dispose();
                da.Dispose();
                ds.Dispose();
                cmd.Dispose();

              
            }
            else
            {
                // OTP wrong
                Response.Write("<script>alert('Invalid OTP');</script>");
            }

        
        }
        else
        {
            Response.Write("<script>alert('Session Expired. Please request OTP again.');</script>");
        }
    }
}