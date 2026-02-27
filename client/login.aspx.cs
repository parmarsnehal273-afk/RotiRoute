using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;


public partial class login : System.Web.UI.Page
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
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnid_Click(object sender, EventArgs e)
    {
      //  mycon();
      //  cmd = new SqlCommand("select * from UserTbl where Email=@em and Password=@ps", con);
      //  cmd.Parameters.AddWithValue("@em", Txtemail.Text);
      //  cmd.Parameters.AddWithValue("@ps", Txtpassword.Text);
      //  da = new SqlDataAdapter(cmd);
      //  ds = new DataSet();
      //  da.Fill(ds);
      ///*  if(ds.Tables[0].Rows.Count > 0)
      //  {
      //      Session["User"] = ds.Tables[0].Rows[0]["UserId"].ToString();
      //      Response.Redirect("/client/welcome.aspx");


      //  }
      //  else
      //  {

      //      Response.Write("<script>alert('Please enter correct email or password')</script>");
      //  }*/

      //  if (ds.Tables[0].Rows.Count > 0)
      //  {
      //      if (ds.Tables[0].Rows[0]["IsActive"].ToString() == "True" && ds.Tables[0].Rows[0]["IsVerified"].ToString() ==  "True")
      //      {
      //          if (ds.Tables[0].Rows[0]["UserType"].ToString() == "1")
      //          {
      //              Session["User"] = ds.Tables[0].Rows[0]["UserId"].ToString();
      //              Response.Redirect("/client/home.aspx");
      //              //Response.Redirect("/client/welcome.aspx");
      //          }
      //         /* else if (ds.Tables[0].Rows[0]["UserType"].ToString() == "2")
      //          {
      //              Session["KUser"] = ds.Tables[0].Rows[0]["UserId"].ToString();

      //              Response.Redirect("/kitchenpatner/Dashboard.aspx");

      //          }*/
      //           else if (ds.Tables[0].Rows[0]["UserType"].ToString() == "3")
      //          {
      //              Session["dUser"] = ds.Tables[0].Rows[0]["UserId"].ToString();

      //              Response.Redirect("/deliverypartner/Dashboard.aspx");

      //          }
      //      }
      //      else
      //      {
      //         /* Response.Write("<script>alert('Your Account is not Active')</script>"); */
      //          if(ds.Tables[0].Rows[0]["IsVerified"].ToString() ==  "False")
      //          {
      //              Random r = new Random();
      //              string OTP = r.Next(1000, 9999).ToString();
      //              Session["userOTP"] = OTP;
      //              Session["tempUser"] = ds.Tables[0].Rows[0]["UserId"].ToString();

      //              string EmailTemplate = File.ReadAllText(Server.MapPath("~/EmailTemplate/OTPtemplate.html"));

      //              EmailTemplate = EmailTemplate.Replace("{{CustomerName}}", ds.Tables[0].Rows[0]["UserName"].ToString());
      //              EmailTemplate = EmailTemplate.Replace("{{OTP}}", OTP);
      //              EmailTemplate = EmailTemplate.Replace("{{Year}}", DateTime.Now.Year.ToString());

      //              if (emailsender.SendMail("Your Account Verification OTP", ds.Tables[0].Rows[0]["Email"].ToString(), EmailTemplate) == true)
      //              {
      //                  Response.Write("<script>alert('OTP sent successfully to your email')</script>");
                        
      //              }
      //              else
      //              {
      //                  Response.Write("<script>alert('Something went wrong in mail service')</script>");
      //              }



      //          }
      //      }

      //  }
      //  else
      //  {

      //      Response.Write("<script>alert('Please enter correct email or password')</script>");
      //  }
       
      //  con.Close();
      //  con.Dispose();
      //  ds.Dispose();
      //  da.Dispose();
        mycon();
        cmd = new SqlCommand("select ut.*,dpt.PartnerStatus from UserTbl as ut left outer join DeliverypartnerTbl as dpt on ut.UserId =dpt.UserId where ut.Email=@em and ut.Password=@ps", con);
        cmd.Parameters.AddWithValue("@em", Txtemail.Text);
        cmd.Parameters.AddWithValue("@ps", Txtpassword.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        //  Session["User"] = ds.Tables[0].Rows[0]["UserId"].ToString();
        // Response.Redirect("/client/welcome.aspx");

        if (ds.Tables[0].Rows.Count > 0)
        {
            if (ds.Tables[0].Rows[0]["IsActive"].ToString() == "False")
            {
                Response.Write("<script>alert('Your account has been deactivated. Please contact support.')</script>");
                return;
            }
            if (ds.Tables[0].Rows[0]["PartnerStatus"].ToString() == "0")
            {
                Response.Write("<script>alert('Your account has been deactivated. Please contact support.')</script>");
                return;
            }
            if (ds.Tables[0].Rows[0]["IsActive"].ToString() == "True" && ds.Tables[0].Rows[0]["IsVerified"].ToString() == "True")
            {
                if (ds.Tables[0].Rows[0]["UserType"].ToString() == "1")
                {
                    Session["User"] = ds.Tables[0].Rows[0]["UserId"].ToString();
                    Response.Redirect("/client/home.aspx");

                }
                else if (ds.Tables[0].Rows[0]["UserType"].ToString() == "2")
                {
                    Session["KUser"] = ds.Tables[0].Rows[0]["UserId"].ToString();
                    Response.Redirect("/kitchenpatner/Dashboard.aspx");

                }
                   else if (ds.Tables[0].Rows[0]["UserType"].ToString() == "3")
               {
                  Session["dUser"] = ds.Tables[0].Rows[0]["UserId"].ToString();

                Response.Redirect("/deliverypartner/Dashboard.aspx");

              }
            }
            else
            {

                if (ds.Tables[0].Rows[0]["IsVerified"].ToString() == "False")
                {
                    Random r = new Random();
                    string OTP = r.Next(1000, 9999).ToString();
                    Session["userOTP"] = OTP;
                    Session["tempUser"] = ds.Tables[0].Rows[0]["UserId"].ToString();
                    Session["UserType"] = ds.Tables[0].Rows[0]["UserType"].ToString();


                    string EmailTemplate = File.ReadAllText(Server.MapPath("~/EmailTemplate/OTPverify.html"));

                    EmailTemplate = EmailTemplate.Replace("{{CustomerName}}", ds.Tables[0].Rows[0]["UserName"].ToString());
                    EmailTemplate = EmailTemplate.Replace("{{OTP}}", OTP);
                    EmailTemplate = EmailTemplate.Replace("{{Year}}", DateTime.Now.Year.ToString());

                    if (emailsender.SendMail("Your Account Verification OTP", ds.Tables[0].Rows[0]["Email"].ToString(), EmailTemplate) == true)
                    {
                        Response.Write("<script>alert('OTP sent successfully to your email')</script>");
                        Response.Redirect("/client/OTPVerification.aspx");
                    }
                    else
                    {
                        Response.Write("<script>alert('Something went wrong in mail service')</script>");
                    }


                }

            }

        }
        else
        {

            Response.Write("<script>alert('Please enter correct email or password')</script>");
        }

        con.Close();
        con.Dispose();
        ds.Dispose();
        da.Dispose();


    }
} 