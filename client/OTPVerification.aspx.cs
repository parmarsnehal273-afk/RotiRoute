using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_OTPVerification : System.Web.UI.Page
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
    protected void btnveotp_Click(object sender, EventArgs e)
    {

        string enteredOTP = txtOTP.Text.Trim();

        if (Session["userOTP"] != null)
        {
            string originalOTP = Session["userOTP"].ToString();

            if (enteredOTP == originalOTP)
            {
                mycon();

                cmd = new SqlCommand("Update UserTbl set IsVerified=@IsVer where UserId=@usid", con);
                cmd.Parameters.AddWithValue("@usid", Session["tempUser"].ToString());
                cmd.Parameters.AddWithValue("@IsVer", true);

                cmd.ExecuteNonQuery();   

                con.Close();

                string userType = Session["UserType"].ToString();

                if (userType == "1")
                {
                    Response.Redirect("/client/home.aspx");
                }
                else if (userType == "2")
                {
                    Response.Redirect("/kitchenpatner/Dashboard.aspx");
                }
                else if (userType == "3")
                {
                    Response.Redirect("");
                }

                // OTP correct
                //Response.Write("<script>alert('OTP Verified Successfully');window.location='/kitchenpatner/Dashboard.aspx'</script>");
                //Response.Redirect("/kitchenpatner/Dashboard.aspx");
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