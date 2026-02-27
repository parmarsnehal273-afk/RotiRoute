using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class kitchenpatner_AddtiffenservicesForm : System.Web.UI.Page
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
    //void fillcatdrop()
    //{
    //    mycon();
    //    cmd = new SqlCommand("Select * from KitchenPartnerTbl", con);
    //    da = new SqlDataAdapter(cmd);
    //    ds = new DataSet();
    //    da.Fill(ds);
    //    DropkitchenId.DataSource = ds;
    //    DropkitchenId.DataTextField = "Kitchenname";
    //    DropkitchenId.DataValueField = "KitchenId";
    //    DropkitchenId.DataBind();
    //    con.Close();
    //    con.Dispose();
    //    da.Dispose();
    //    ds.Dispose();
    //    cmd.Dispose();
    //    DropkitchenId.Items.Insert(0, "----SELECT KITCHENID-----");
    //    DropkitchenId.Items[0].Value = "";
    //}
    void fillcatdrop1()
    {
        mycon();
        cmd = new SqlCommand("Select * from FoodTypeTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        Dropfoodtypeid.DataSource = ds;
        Dropfoodtypeid.DataTextField = "Foodtype";
        Dropfoodtypeid.DataValueField = "Foodtypeid";
        Dropfoodtypeid.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
        Dropfoodtypeid.Items.Insert(0, "----SELECT FOODTYPE-----");
        Dropfoodtypeid.Items[0].Value = "";
    }
    void fillcatdrop2()
    {
        mycon();
        cmd = new SqlCommand("Select * from CategoryTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        Dropcategoryid.DataSource = ds;
        Dropcategoryid.DataTextField = "category";
        Dropcategoryid.DataValueField = "CategoryId";
        Dropcategoryid.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
        Dropcategoryid.Items.Insert(0, "----SELECT CATEGORYID-----");
        Dropcategoryid.Items[0].Value = "";
    }
    void fillcatdrop3()
    {
        mycon();
        cmd = new SqlCommand("Select * from SubCategoryTbl where CategoryId=@ctgid", con);
        cmd.Parameters.AddWithValue("@ctgid", Dropcategoryid.Text);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        Dropsubcategoryid.DataSource = ds;
        Dropsubcategoryid.DataTextField = "Subcategory";
        Dropsubcategoryid.DataValueField = "SubCategoryId";
        Dropsubcategoryid.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
        Dropsubcategoryid.Items.Insert(0, "----SELECT SUBCATEGORYID-----");
        Dropsubcategoryid.Items[0].Value = "";
    }

    void Editdata()
    {
        if (Request.QueryString["kmid"] != null)
        {
            btnsave.Text = "Update";
            mycon();
            cmd = new SqlCommand("select * from kitchenMenuTbl where kitchenMenuid=@kid", con);
            cmd.Parameters.AddWithValue("@kid", Request.QueryString["kmid"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);

            //DropkitchenId.Text = ds.Tables[0].Rows[0]["kitchenId"].ToString();
            Dropfoodtypeid.Text = ds.Tables[0].Rows[0]["Foodtypeid"].ToString();
            Dropcategoryid.Text = ds.Tables[0].Rows[0]["CategoryId"].ToString();

            string subcategoryId = ds.Tables[0].Rows[0]["SubCategoryId"].ToString();

            txtfoodtitle.Text = ds.Tables[0].Rows[0]["FoodTitle"].ToString();
            Imgfoodphoto.ImageUrl = ds.Tables[0].Rows[0]["FoodPhoto"].ToString();
            Txtprice.Text = ds.Tables[0].Rows[0]["Price"].ToString();
            txtmenudesription.Text = ds.Tables[0].Rows[0]["MenuDescription"].ToString();
            dropsubscription.Text = ds.Tables[0].Rows[0]["MenuSubscription"].ToString();


            con.Close();
            con.Dispose();
            cmd.Dispose();
            ds.Dispose();
            da.Dispose();
            fillcatdrop3();
            Dropsubcategoryid.Text = subcategoryId;

        }
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            fillcatdrop1();
            fillcatdrop2();

            Editdata();
        }

    }
    protected void btnsave_Click(object sender, EventArgs e)
    {
        string path = "";

        if (Request.QueryString["kmid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Update kitchenMenuTbl set kitchenId=@kid,Foodtypeid=@fid,CategoryId=@cid,SubCategoryId=@scid,FoodTitle=@ft,FoodPhoto=@fp,Price=@price,MenuDescription=@mnd,MenuSubscription=@ms where kitchenMenuid=@ktmid", con);
            cmd.Parameters.AddWithValue("@ktmid", Request.QueryString["kmid"]);

            cmd.Parameters.AddWithValue("@kid", Session["KUser"].ToString());
            cmd.Parameters.AddWithValue("@fid", Dropfoodtypeid.Text);
            cmd.Parameters.AddWithValue("@cid", Dropcategoryid.Text);
            cmd.Parameters.AddWithValue("@scid", Dropsubcategoryid.Text);
            cmd.Parameters.AddWithValue("@ft", txtfoodtitle.Text);
            if (FileUpload5.HasFile)
            {
                FileUpload5.SaveAs(Server.MapPath("~/img/" + FileUpload5.FileName));
                path = "~/img/" + FileUpload5.FileName;
            }
            else
            {
                path = Imgfoodphoto.ImageUrl;
            }
            cmd.Parameters.AddWithValue("@fp", path);
            cmd.Parameters.AddWithValue("@price", Txtprice.Text);
            cmd.Parameters.AddWithValue("@mnd", txtmenudesription.Text);
            cmd.Parameters.AddWithValue("@ms", dropsubscription.Text);

            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('Tiffin service updated successfully.');window.location='/kitchenpatner/AddtiffenservicesList.aspx';</script>");


            con.Close();
            con.Dispose();
            cmd.Dispose();


        }
        else
        {
            mycon();
            cmd = new SqlCommand("select kitchenMenuid from kitchenMenuTbl where kitchenId=@ktcid and FoodTitle=@ft", con);
            cmd.Parameters.AddWithValue("@ktcid", Session["KUser"].ToString());
            cmd.Parameters.AddWithValue("@ft", txtfoodtitle.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                Response.Write("<script>alert('This Menu Item (" + txtfoodtitle.Text + ") is All Ready Existed.')</script>");
            }
            else
            {
                mycon();
                cmd = new SqlCommand("insert into kitchenMenuTbl values(@kid,@fid,@cid,@scid,@fdt,@fp,@price,@md,@ms,@ver,@active,@date)", con);

                cmd.Parameters.AddWithValue("@kid", Session["KUser"].ToString());
                cmd.Parameters.AddWithValue("@fid", Dropfoodtypeid.Text);
                cmd.Parameters.AddWithValue("@cid", Dropcategoryid.Text);
                cmd.Parameters.AddWithValue("@scid", Dropsubcategoryid.Text);
                cmd.Parameters.AddWithValue("@fdt", txtfoodtitle.Text);
                if (FileUpload5.HasFile)
                {
                    FileUpload5.SaveAs(Server.MapPath("~/img/" + FileUpload5.FileName));
                    path = "~/img/" + FileUpload5.FileName;
                }
                cmd.Parameters.AddWithValue("@fp", path);
                cmd.Parameters.AddWithValue("@price", Txtprice.Text);
                cmd.Parameters.AddWithValue("@md", txtmenudesription.Text);
                cmd.Parameters.AddWithValue("@ms", dropsubscription.Text);
                cmd.Parameters.AddWithValue("@ver", 0);
                cmd.Parameters.AddWithValue("@active", 1);
                cmd.Parameters.AddWithValue("@date", System.DateTime.Now.ToString());
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Tiffin service added successfully.');window.location='/kitchenpatner/AddtiffenservicesList.aspx'</script>");
                
                con.Close();
                con.Dispose();
                cmd.Dispose();



            }
        }

    }

    protected void Dropcategoryid_SelectedIndexChanged(object sender, EventArgs e)
    {
        fillcatdrop3();
    }
    protected void CustomValidator7_ServerValidate(object source, ServerValidateEventArgs args)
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
}