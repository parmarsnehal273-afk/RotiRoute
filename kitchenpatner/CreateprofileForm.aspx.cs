using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class kitchenpatner_CreateprofileForm : System.Web.UI.Page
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
    /*void fillcatdrop()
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
    }*/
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
    void Griddata()
    {
        if (Session["KUser"] != null)
        {

            mycon();
            cmd = new SqlCommand("select * from KitchenPartnerTbl where UserId=@id", con);
            cmd.Parameters.AddWithValue("@id", Session["KUser"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);


            txtkitchenname.Text = ds.Tables[0].Rows[0]["Kitchenname"].ToString();
            txtownername.Text = ds.Tables[0].Rows[0]["OwnerName"].ToString();
            txtkitchencontactno.Text = ds.Tables[0].Rows[0]["KitchencontactNo"].ToString();
            txtownercontactno.Text = ds.Tables[0].Rows[0]["OwnercontactNo"].ToString();
            txtaddress.Text = ds.Tables[0].Rows[0]["Address"].ToString();
            Dropcityid.Text = ds.Tables[0].Rows[0]["CityId"].ToString();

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
            fillcatdrop1();
            Griddata();


        }

    }

    protected void Dropcityid_SelectedIndexChanged(object sender, EventArgs e)
    {
        fillcatdrop2();
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        if (Session["KUser"] != null)
        {
            mycon();
            cmd = new SqlCommand("update KitchenPartnerTbl set Kitchenname=@kn,OwnerName=@on,KitchencontactNo=@kcn,OwnercontactNo=@ocn,Address=@adrs,CityId=@city,AreaId=@area where UserId=@id", con);
            cmd.Parameters.AddWithValue("@id", Session["KUser"]);

            cmd.Parameters.AddWithValue("@kn", txtkitchenname.Text);
            cmd.Parameters.AddWithValue("@on", txtownername.Text);
            cmd.Parameters.AddWithValue("@kcn", txtkitchencontactno.Text);
            cmd.Parameters.AddWithValue("@ocn", txtownercontactno.Text);
            cmd.Parameters.AddWithValue("@adrs", txtaddress.Text);
            cmd.Parameters.AddWithValue("@city", Dropcityid.Text);
            cmd.Parameters.AddWithValue("@area", Dropareaid.Text);


            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('👍 Profile updated successfully.')</script>");

            con.Close();
            con.Dispose();
            cmd.Dispose();

        }
    }
}