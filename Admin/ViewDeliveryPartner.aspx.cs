using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_ViewDeliveryPartner : System.Web.UI.Page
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
    void fillcatdrop1()
    {
        mycon();
        cmd = new SqlCommand("Select * from CityTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        Dropcityid.DataSource = ds;
        Dropcityid.DataTextField = "City";
        Dropcityid.DataValueField = "CityId";
        Dropcityid.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
        Dropcityid.Items.Insert(0, "----SELECT CITY-----");
        Dropcityid.Items[0].Value = "";
    }
    void Griddata()
    {
        if (Request.QueryString["uid"] != null)
        {

            mycon();
            cmd = new SqlCommand("select dpt.*,ut.UserName,ut.Mobile,ut.Email from DeliverypartnerTbl as dpt left outer join UserTbl as ut on dpt.UserId=ut.UserId where dpt.UserId=@id", con);
            cmd.Parameters.AddWithValue("@id", Request.QueryString["uid"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);


            Txtfullname.Text = ds.Tables[0].Rows[0]["UserName"].ToString();
            Dropcityid.Text = ds.Tables[0].Rows[0]["CityId"].ToString();
            txtemail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
            DropVehicletype.Text = ds.Tables[0].Rows[0]["VehicleType"].ToString();
            txtAadharno.Text = ds.Tables[0].Rows[0]["AadhaarNo"].ToString();
            txtMobile.Text = ds.Tables[0].Rows[0]["Mobile"].ToString();
            txtpincode.Text = ds.Tables[0].Rows[0]["Pincode"].ToString();
            txtVehiclenumber.Text = ds.Tables[0].Rows[0]["VehicleNumber"].ToString();
            txtLicenseNo.Text = ds.Tables[0].Rows[0]["LicenseNo"].ToString();
            txtaddress.Text = ds.Tables[0].Rows[0]["Address"].ToString();
            ImgadharFront.ImageUrl = ds.Tables[0].Rows[0]["AadhaarFront"].ToString();
            HladharFront.NavigateUrl = ds.Tables[0].Rows[0]["AadhaarFront"].ToString();
            ImgAadharBack.ImageUrl = ds.Tables[0].Rows[0]["AadhaarBack"].ToString();
            HlAadharback.NavigateUrl = ds.Tables[0].Rows[0]["AadhaarBack"].ToString();
            ImgLicenseFront.ImageUrl = ds.Tables[0].Rows[0]["LicenseFront"].ToString();
            HlLicenseFront.NavigateUrl = ds.Tables[0].Rows[0]["LicenseFront"].ToString();
            ImgLicenseBack.ImageUrl = ds.Tables[0].Rows[0]["LicenseBack"].ToString();
            HlLicenseBack.NavigateUrl = ds.Tables[0].Rows[0]["LicenseBack"].ToString();
            Imgprofileimage.ImageUrl = ds.Tables[0].Rows[0]["ProfileImage"].ToString();
            HlProfileimage.NavigateUrl = ds.Tables[0].Rows[0]["ProfileImage"].ToString();
            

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
            
            fillcatdrop1();
            Griddata();
            if(Request.QueryString["uid"] != null)
            {
                mycon();
                cmd = new SqlCommand("select PartnerStatus from DeliverypartnerTbl where UserId=@uid", con);
                cmd.Parameters.AddWithValue("@uid", Request.QueryString["uid"]);
                int partnerstatus = Convert.ToInt32(cmd.ExecuteScalar());
                if(partnerstatus == 1)
                {
                    btnVerify.Visible = false;
                    btnDeaactive.Visible = true;
                }
                else
                {
                    btnVerify.Visible = true;
                    btnDeaactive.Visible = false;
                }
            }


        }
    }
    protected void btnVerify_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["uid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Update DeliverypartnerTbl set IsOnline=@Iol,PartnerStatus=@pstatus where UserId=@usid", con);
            cmd.Parameters.AddWithValue("@usid", Request.QueryString["uid"]);
            cmd.Parameters.AddWithValue("@Iol", true);
            cmd.Parameters.AddWithValue("@pstatus", 1);
            cmd.ExecuteNonQuery();

            cmd = new SqlCommand("Update UserTbl set IsVerified=@IsVer, IsActive=@IsAct where UserId=@usid", con);
            cmd.Parameters.AddWithValue("@usid", Request.QueryString["uid"]);
            cmd.Parameters.AddWithValue("@IsVer", true);
            cmd.Parameters.AddWithValue("@IsAct", true);
            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('✅ Delivery Partner Account verify successfully.')</script>");

            string EmailTemplate = File.ReadAllText(Server.MapPath("~/EmailTemplate/DeliverypartnerVerify.html"));
            EmailTemplate = EmailTemplate.Replace("{{DeliveryPartnerName}}", Txtfullname.Text);
            EmailTemplate = EmailTemplate.Replace("{{EmailAddress}}", txtemail.Text);
            //EmailTemplate = EmailTemplate.Replace("{{Password}}", password);
            EmailTemplate = EmailTemplate.Replace("[Year]", DateTime.Now.ToString());


            if (emailsender.SendMail(" Welcome ! your Delivery Partner Account Is Ready", txtemail.Text, EmailTemplate) == true)
            {
                Response.Write("<script>alert('Delivery Partner email is successfully send')</script>");
            }
            else
            {
                Response.Write("<script>alert('something wrong is mail services')</script>");
            }
            con.Close();
            con.Dispose();
            cmd.Dispose();
        }
    }
    protected void btnDeaactive_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["uid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Update DeliverypartnerTbl set PartnerStatus=@pst where UserId=@usid", con);
            cmd.Parameters.AddWithValue("@usid", Request.QueryString["uid"]);
            cmd.Parameters.AddWithValue("@pst", 0);
            cmd.ExecuteNonQuery();

            cmd = new SqlCommand("Update UserTbl set IsActive=@Iol where UserId=@usid", con);
            cmd.Parameters.AddWithValue("@usid", Request.QueryString["uid"]);
            cmd.Parameters.AddWithValue("@Iol", false);
            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('Deliverypartner Deaactive.')</script>");

            con.Close();
            con.Dispose();
            cmd.Dispose();
        }
    }
}