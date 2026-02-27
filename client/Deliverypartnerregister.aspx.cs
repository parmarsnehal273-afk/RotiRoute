using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_Deliverypartnerregister : System.Web.UI.Page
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
        Dropcity.DataSource = ds;
        Dropcity.DataTextField = "City";
        Dropcity.DataValueField = "CityId";
        Dropcity.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
        Dropcity.Items.Insert(0, "----SELECT  CITY -----");
        Dropcity.Items[0].Value = "";
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            fillcatdrop1();

        }
    }
    protected void btnReg_Click(object sender, EventArgs e)
    {

        mycon();
        cmd = new SqlCommand("select UserId from UserTbl  where Email=@email or Mobile=@mbo",con);
      
        cmd.Parameters.AddWithValue("@email", Txtemail.Text);
        cmd.Parameters.AddWithValue("@mbo", txtmobile.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            Response.Write("<script>alert('Mobile and Email is all Ready store.')</script>");
        }
        else
        {



            Random r = new Random();
            string password = r.Next(100000, 999999) + DateTime.Now.ToString("yyyyMMddhhssmmffffff");

            mycon();
            cmd = new SqlCommand("insert into UserTbl values(@uesty,@nm,@em,@mob,@ps,@ver,@active,@date)", con);
            cmd.Parameters.AddWithValue("@uesty", "3");
            cmd.Parameters.AddWithValue("@nm", Txtfullname.Text);
            cmd.Parameters.AddWithValue("@em", Txtemail.Text);
            cmd.Parameters.AddWithValue("@mob", txtmobile.Text);
            cmd.Parameters.AddWithValue("@ps", password);
            cmd.Parameters.AddWithValue("@ver", 0);
            cmd.Parameters.AddWithValue("@active", 0);
            cmd.Parameters.AddWithValue("@date", System.DateTime.Now.ToString());
            cmd.ExecuteNonQuery();

            cmd = new SqlCommand("select max(UserId) As UserId from UserTbl", con);
            var ID = cmd.ExecuteScalar();


            string path = "";
            mycon();
            cmd = new SqlCommand("insert into DeliverypartnerTbl values(@uid,@address,@City,@pin,@vehicaltype,@vehicalNo,@Aadharno,@AadharFront,@Aadharback,@Lno,@licensefront,@licenseBack,@profileImage,@isonline,@partnerstatus,@date)", con);
            cmd.Parameters.AddWithValue("@uid", ID);
            cmd.Parameters.AddWithValue("@address", txtaddress.Text);
            cmd.Parameters.AddWithValue("@City", Dropcity.Text);
            cmd.Parameters.AddWithValue("@pin", txtpincode.Text);
            cmd.Parameters.AddWithValue("@vehicaltype", Dropvehicle.Text);
            cmd.Parameters.AddWithValue("@vehicalNo", txtvno.Text);
            cmd.Parameters.AddWithValue("@Aadharno", TxtAadharno.Text);



            if (FileUpload1.HasFile)
            {
                FileUpload1.SaveAs(Server.MapPath("~/img/" + FileUpload1.FileName));
                path = "~/img/" + FileUpload1.FileName;
            }
            cmd.Parameters.AddWithValue("@AadharFront", path);

            if (FileUpload4.HasFile)
            {
                FileUpload4.SaveAs(Server.MapPath("~/img/" + FileUpload4.FileName));
                path = "~/img/" + FileUpload4.FileName;
            }
            cmd.Parameters.AddWithValue("@Aadharback", path);
            cmd.Parameters.AddWithValue("@Lno", txtlno.Text);


            if (FileUpload2.HasFile)
            {
                FileUpload2.SaveAs(Server.MapPath("~/img/" + FileUpload2.FileName));
                path = "~/img/" + FileUpload2.FileName;
            }
            cmd.Parameters.AddWithValue("@licensefront", path);

            if (FileUpload5.HasFile)
            {
                FileUpload5.SaveAs(Server.MapPath("~/img/" + FileUpload5.FileName));
                path = "~/img/" + FileUpload5.FileName;
            }
            cmd.Parameters.AddWithValue("@licenseBack", path);

            if (FileUpload3.HasFile)
            {
                FileUpload3.SaveAs(Server.MapPath("~/img/" + FileUpload3.FileName));
                path = "~/img/" + FileUpload3.FileName;
            }
            cmd.Parameters.AddWithValue("@profileImage", path);
            cmd.Parameters.AddWithValue("@isonline", false);
            cmd.Parameters.AddWithValue("@partnerstatus", 0);
            cmd.Parameters.AddWithValue("@date", System.DateTime.Now.ToString());
            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('Your Delivery Patner Profile Registration is Successfully Done. One Your Profile is Verified  Within 72 Hour then You Can Login Profile.')</script>");
            con.Close();
            con.Dispose();
            cmd.Dispose();


            string EmailTemplate = File.ReadAllText(Server.MapPath("~/EmailTemplate/DeliverypartnerRegistration.html"));
            EmailTemplate = EmailTemplate.Replace("{{DeliveryPartnerName}}", Txtfullname.Text);
            EmailTemplate = EmailTemplate.Replace("{{EmailAddress}}", Txtemail.Text);
            EmailTemplate = EmailTemplate.Replace("{{Password}}", password);
            EmailTemplate = EmailTemplate.Replace("[Year]", DateTime.Now.ToString());


            if (emailsender.SendMail(" Welcome ! your Delivery Partner Account Is Ready", Txtemail.Text, EmailTemplate) == true)
            {
                Response.Write("<script>alert('Delivery Partner email is successfully send.');window.location='/client/registersucessfully.aspx';</script>");
            }
            else
            {
                Response.Write("<script>alert('something wrong is mail services')</script>");

            }





        }

    }
   

    protected void CustomValidator1_ServerValidate1(object source, ServerValidateEventArgs args)
    {
        Int64 size = FileUpload4.FileContent.Length / 1024;
        if (size > 20480)
        {
            args.IsValid = false;
        }
        else
        {
            args.IsValid = true;
        }
    }
    protected void CustomValidator2_ServerValidate(object source, ServerValidateEventArgs args)
    {
        Int64 size = FileUpload2.FileContent.Length / 1024;
        if (size > 20480)
        {
            args.IsValid = false;
        }
        else
        {
            args.IsValid = true;
        }
    }
    protected void CustomValidator3_ServerValidate(object source, ServerValidateEventArgs args)
    {
        Int64 size = FileUpload5.FileContent.Length / 1024;
        if (size > 20480)
        {
            args.IsValid = false;
        }
        else
        {
            args.IsValid = true;
        }
    }
    protected void CustomValidator4_ServerValidate(object source, ServerValidateEventArgs args)
    {
        Int64 size = FileUpload3.FileContent.Length / 1024;
        if (size > 20480)
        {
            args.IsValid = false;
        }
        else
        {
            args.IsValid = true;
        }
    }
    protected void CustomValidator5_ServerValidate(object source, ServerValidateEventArgs args)
    {
        Int64 size = FileUpload1.FileContent.Length / 1024;
        if (size > 20480)
        {
            args.IsValid = false;
        }
        else
        {
            args.IsValid = true;
        }
    }
}