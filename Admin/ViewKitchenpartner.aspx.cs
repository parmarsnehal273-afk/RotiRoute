using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_ViewKitchenpartner : System.Web.UI.Page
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
    void fillcatdrop2()
    {
        mycon();
        cmd = new SqlCommand("Select * from AreaTbl Where CityId=@cid", con);
        cmd.Parameters.AddWithValue("@cid", Dropcityid.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        Dropareaid.DataSource = ds;
        Dropareaid.DataTextField = "City";
        Dropareaid.DataValueField = "CityId";
        Dropareaid.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
        Dropareaid.Items.Insert(0, "----SELECT AREA -----");
        Dropareaid.Items[0].Value = "";
    }
    void fillcatdrop()
   {
       mycon();
       cmd = new SqlCommand("Select * from KitchenCategoryTbl", con);
       da = new SqlDataAdapter(cmd);
       ds = new DataSet();
       da.Fill(ds);
       Dropkitchencategory.DataSource = ds;
       Dropkitchencategory.DataTextField = "kitchenCategory";
       Dropkitchencategory.DataValueField = "KitchencategoryId";
       Dropkitchencategory.DataBind();
       con.Close();
       con.Dispose();
       da.Dispose();
       ds.Dispose();
       cmd.Dispose();
       Dropkitchencategory.Items.Insert(0, "----SELECT A VALUE-----");
       Dropkitchencategory.Items[0].Value = "";
   }
    void Griddata()
    {
       if(Request.QueryString["uid"] !=null)
        {

            mycon();
            cmd = new SqlCommand("select kpt.*,ut.UserName,ut.Mobile,ut.Email from KitchenPartnerTbl as kpt left outer join UserTbl as ut on kpt.UserId=ut.UserId  where kpt.UserId=@id", con);
            cmd.Parameters.AddWithValue("@id", Request.QueryString["uid"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);


            Txtfullname.Text = ds.Tables[0].Rows[0]["UserName"].ToString();
            txtmobile.Text = ds.Tables[0].Rows[0]["Mobile"].ToString();
            txtownercontactno.Text = ds.Tables[0].Rows[0]["OwnercontactNo"].ToString();
            Dropcityid.Text = ds.Tables[0].Rows[0]["CityId"].ToString();
            Dropkitchencategory.Text = ds.Tables[0].Rows[0]["KitchenCategoryId"].ToString();
            txtkitchenname.Text = ds.Tables[0].Rows[0]["Kitchenname"].ToString();
            txtemail.Text = ds.Tables[0].Rows[0]["Email"].ToString();
            txtkitchencontactno.Text = ds.Tables[0].Rows[0]["KitchencontactNo"].ToString();
            txtownername.Text = ds.Tables[0].Rows[0]["OwnerName"].ToString();
            txtaddress.Text = ds.Tables[0].Rows[0]["Address"].ToString();
            Imgadharcard.ImageUrl = ds.Tables[0].Rows[0]["Adharcard"].ToString();
            Hladharcard.NavigateUrl = ds.Tables[0].Rows[0]["Adharcard"].ToString();
            Imgkitchenlogo.ImageUrl = ds.Tables[0].Rows[0]["KitchenLogo"].ToString();
            Hlkitchenlogo.NavigateUrl = ds.Tables[0].Rows[0]["KitchenLogo"].ToString();
            Imgkitchenphoto.ImageUrl = ds.Tables[0].Rows[0]["KitchenPhoto"].ToString();
            HlKitchenphoto.NavigateUrl = ds.Tables[0].Rows[0]["KitchenPhoto"].ToString();
            Imgkitchenbanerphoto.ImageUrl = ds.Tables[0].Rows[0]["KitchenbanerPhoto"].ToString();
            HlKitchenbanerphoto.NavigateUrl = ds.Tables[0].Rows[0]["KitchenbanerPhoto"].ToString();
            Imgonwrphoto.ImageUrl = ds.Tables[0].Rows[0]["OwnerPhoto"].ToString();
            Hlownerphoto.NavigateUrl = ds.Tables[0].Rows[0]["OwnerPhoto"].ToString();
            Imgaddressproof.ImageUrl = ds.Tables[0].Rows[0]["AddressProof"].ToString();
            HlAddressProof.NavigateUrl = ds.Tables[0].Rows[0]["AddressProof"].ToString();
            ImgCloudkitchenlicence.ImageUrl = ds.Tables[0].Rows[0]["CloudkitchenLicence"].ToString();
            HlCloudKitchenLicence.NavigateUrl = ds.Tables[0].Rows[0]["CloudkitchenLicence"].ToString();
            
            string areaId = ds.Tables[0].Rows[0]["AreaId"].ToString();

            con.Close();
            con.Dispose();
            cmd.Dispose();
            ds.Dispose();
            da.Dispose();
            fillcatdrop2();
            Dropareaid.Text = areaId;
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            fillcatdrop();
            fillcatdrop1();
            Griddata();

        }
    }
    
    protected void Dropcityid_SelectedIndexChanged(object sender, EventArgs e)
    {
        fillcatdrop2();
    }
    protected void btnVerify_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["uid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Update KitchenPartnerTbl set Isverified=@Ivf where UserId=@usid", con);
            cmd.Parameters.AddWithValue("@usid", Request.QueryString["uid"]);
            cmd.Parameters.AddWithValue("@Ivf", true);
            cmd.ExecuteNonQuery();

            cmd = new SqlCommand("Update UserTbl set IsVerified=@IsVer, IsActive=@IsAct where UserId=@usid", con);
            cmd.Parameters.AddWithValue("@usid", Request.QueryString["uid"]);
            cmd.Parameters.AddWithValue("@IsVer", true);
            cmd.Parameters.AddWithValue("@IsAct", true);
            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('✅ Kitchen Partner Account verify successfully.')</script>");

            string EmailTemplate = File.ReadAllText(Server.MapPath("~/EmailTemplate/KitchenpartnerVerify.html"));
            EmailTemplate = EmailTemplate.Replace("{{KitchenPartnerName}}", Txtfullname.Text);
            EmailTemplate = EmailTemplate.Replace("{{EmailAddress}}", txtemail.Text);
            //EmailTemplate = EmailTemplate.Replace("{{Password}}", password);
            EmailTemplate = EmailTemplate.Replace("[Year]", DateTime.Now.ToString());


            if (emailsender.SendMail(" Welcome ! your Kitchen Partner Account Is Ready", txtemail.Text, EmailTemplate) == true)
            {
                Response.Write("<script>alert('Kitchen Partner email is successfully send')</script>");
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
   
}