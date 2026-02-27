using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;

public partial class client_kitchenpatnerregister : System.Web.UI.Page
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
        Dropkitchencategory.Items.Insert(0, "----SELECT KITCHENCATEGORY-----");
        Dropkitchencategory.Items[0].Value = "";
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
        Dropcityid.Items.Insert(0, "----SELECT  CITY -----");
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
        Dropareaid.Items.Insert(0, "----SELECT AREA-----");
        Dropareaid.Items[0].Value = "";
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            fillcatdrop();

            fillcatdrop1();
        }
    }
    protected void btnReg_Click(object sender, EventArgs e)
    {
        mycon();
        cmd = new SqlCommand("select UserId from UserTbl where Mobile=@mbl or Email=@eml", con);
        cmd.Parameters.AddWithValue("@mbl", txtmobile.Text);
        cmd.Parameters.AddWithValue("@eml", txtemail.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            Response.Write("<script>alert('Mobile and Email is All Ready Existed.')</script>");
        }
        else
        {

            Random r = new Random();
            string password = r.Next(100000, 999999) + DateTime.Now.ToString("yyyyMMddhhssmmffffff");

            mycon();
            cmd = new SqlCommand("insert into UserTbl values(@uesty,@nm,@em,@mob,@ps,@ver,@active,@date)", con);
            cmd.Parameters.AddWithValue("@uesty", "2");
            cmd.Parameters.AddWithValue("@nm", Txtfullname.Text);
            cmd.Parameters.AddWithValue("@em", txtemail.Text);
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
            cmd = new SqlCommand("insert into KitchenPartnerTbl values(@uid,@kci,@kn,@on,@kcn,@ocn,@adrs,@city,@area,@addsp,@ckl,@ac,@kp,@op,@kl,@kbp,@ver,@date,@verdate)", con);
            cmd.Parameters.AddWithValue("@uid", ID);
            cmd.Parameters.AddWithValue("@kci", Dropkitchencategory.Text);
            cmd.Parameters.AddWithValue("@kn", txtkitchenname.Text);
            cmd.Parameters.AddWithValue("@on", txtownername.Text);
            cmd.Parameters.AddWithValue("@kcn", txtkitchencontactno.Text);
            cmd.Parameters.AddWithValue("@ocn", txtownercontactno.Text);
            cmd.Parameters.AddWithValue("@adrs", txtaddress.Text);
            cmd.Parameters.AddWithValue("@city", Dropcityid.Text);
            cmd.Parameters.AddWithValue("@area", Dropareaid.Text);
            if (FileUpload6.HasFile)
            {
                FileUpload6.SaveAs(Server.MapPath("~/img/" + FileUpload6.FileName));
                path = "~/img/" + FileUpload6.FileName;
            }
            cmd.Parameters.AddWithValue("@addsp", path);

            if (FileUpload7.HasFile)
            {
                FileUpload7.SaveAs(Server.MapPath("~/img/" + FileUpload7.FileName));
                path = "~/img/" + FileUpload7.FileName;
            }
            cmd.Parameters.AddWithValue("@ckl", path);

            if (FileUpload1.HasFile)
            {
                FileUpload1.SaveAs(Server.MapPath("~/img/" + FileUpload1.FileName));
                path = "~/img/" + FileUpload1.FileName;
            }
            cmd.Parameters.AddWithValue("@ac", path);

            if (FileUpload2.HasFile)
            {
                FileUpload2.SaveAs(Server.MapPath("~/img/" + FileUpload2.FileName));
                path = "~/img/" + FileUpload2.FileName;
            }
            cmd.Parameters.AddWithValue("@kp", path);

            if (FileUpload3.HasFile)
            {
                FileUpload3.SaveAs(Server.MapPath("~/img/" + FileUpload3.FileName));
                path = "~/img/" + FileUpload3.FileName;
            }
            cmd.Parameters.AddWithValue("@op", path);

            if (FileUpload4.HasFile)
            {
                FileUpload4.SaveAs(Server.MapPath("~/img/" + FileUpload4.FileName));
                path = "~/img/" + FileUpload4.FileName;
            }
            cmd.Parameters.AddWithValue("@kl", path);

            if (FileUpload5.HasFile)
            {
                FileUpload5.SaveAs(Server.MapPath("~/img/" + FileUpload5.FileName));
                path = "~/img/" + FileUpload5.FileName;
            }
            cmd.Parameters.AddWithValue("@kbp", path);
            cmd.Parameters.AddWithValue("@ver", 0);
            cmd.Parameters.AddWithValue("@date", System.DateTime.Now.ToString());
            cmd.Parameters.AddWithValue("@verdate", System.DateTime.Now.ToString());

            cmd.ExecuteNonQuery();
            if (Page.IsValid)
            {
                Response.Write("<script>alert('Your Kithcen Patner Profile Registration is Successfully Done. One Your Profile is Verified  Within 72 Hour then You Can Login Profile.')</script>");
            }
            con.Close();
            con.Dispose();
            cmd.Dispose();

            string EmailTemplate = File.ReadAllText(Server.MapPath("~/EmailTemplate/KitchenPartnerRegistration.html"));
            EmailTemplate = EmailTemplate.Replace("{{KitchenPartnerName}}", txtkitchenname.Text);
            EmailTemplate = EmailTemplate.Replace("{{EmailAddress}}", txtemail.Text);
            EmailTemplate = EmailTemplate.Replace("{{Password}}", password);
            EmailTemplate = EmailTemplate.Replace("[Year]", DateTime.Now.ToString());


            if (emailsender.SendMail(" Welcome ! your Kitchen Partner Account Is Ready", txtemail.Text, EmailTemplate) == true)
            {
                Response.Write("<script>alert('Kitchen Partner email is successfully send')</script>");
            }
            else
            {
                Response.Write("<script>alert('something wrong is mail services')</script>");

            }

        }

    }
    protected void Dropcityid_SelectedIndexChanged(object sender, EventArgs e)
    {
        fillcatdrop2();
    }
    protected void CustomValidator1_ServerValidate(object source, ServerValidateEventArgs args)
    {
        Int64 size = FileUpload1.FileContent.Length /1024;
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
    protected void CustomValidator3_ServerValidate(object source, ServerValidateEventArgs args)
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
    protected void CustomValidator4_ServerValidate(object source, ServerValidateEventArgs args)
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
    protected void CustomValidator5_ServerValidate(object source, ServerValidateEventArgs args)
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
    protected void CustomValidator6_ServerValidate(object source, ServerValidateEventArgs args)
    {
        Int64 size = FileUpload6.FileContent.Length / 1024;
        if (size > 20480)
        {
            args.IsValid = false;
        }
        else
        {
            args.IsValid = true;
        }
    }
    protected void CustomValidator7_ServerValidate(object source, ServerValidateEventArgs args)
    {
        Int64 size = FileUpload7.FileContent.Length / 1024;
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