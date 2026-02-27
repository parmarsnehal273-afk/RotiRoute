using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class kitchenpatner_AdddailymenuForm : System.Web.UI.Page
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
        cmd = new SqlCommand("Select * from kitchenMenuTbl where kitchenId=@kid", con);
        cmd.Parameters.AddWithValue("@kid", Session["KUser"].ToString());
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        DropkitchenmenuId.DataSource = ds;
        DropkitchenmenuId.DataTextField = "FoodTitle";
        DropkitchenmenuId.DataValueField = "kitchenMenuid";
        DropkitchenmenuId.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
        DropkitchenmenuId.Items.Insert(0, "----SELECT KITCHENMENUID -----");
        DropkitchenmenuId.Items[0].Value = "";
    }
    void Editdata()
    {
        if (Request.QueryString["ktdmid"] != null)
        {
            btnsave.Text = "Update";
            mycon();
            cmd = new SqlCommand("select * from kitchenTifinDailyMenuTbl where KitchenTifinDailyMenuId=@ktid", con);
            cmd.Parameters.AddWithValue("@ktid", Request.QueryString["ktdmid"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);


            DropkitchenmenuId.Text = ds.Tables[0].Rows[0]["KitchenMenuid"].ToString();
            txtmenudescription.Text = ds.Tables[0].Rows[0]["MenuDescription"].ToString();
            txtmenudate.Text = ds.Tables[0].Rows[0]["MenuDate"].ToString();
           
            con.Close();
            con.Dispose();
            cmd.Dispose();
            ds.Dispose();
            da.Dispose();
           
        }
    }
    protected void Page_Load(object sender, EventArgs e)
    {
      if(!IsPostBack)
      {
          if (Session["KUser"] != null)
          {
              fillcatdrop1();
              Editdata();
          }
      }
      
    }
    protected void btnsave_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["ktdmid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Update kitchenTifinDailyMenuTbl set KitchenMenuid=@kmid,MenuDescription=@md,MenuDate=@mdate where KitchenTifinDailyMenuId=@ktmid", con);
            cmd.Parameters.AddWithValue("@ktmid", Request.QueryString["ktdmid"]);

            cmd.Parameters.AddWithValue("@kmid", DropkitchenmenuId.Text);
            cmd.Parameters.AddWithValue("@md", txtmenudescription.Text);
            cmd.Parameters.AddWithValue("@mdate",txtmenudate.Text);
           
            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('Daily Menu updated successfully.');window.location='/kitchenpatner/AdddailymenuList.aspx';</script>");

           
            con.Close();
            con.Dispose();
            cmd.Dispose();

            

        }
        else
        {
            mycon();
            cmd = new SqlCommand("select KitchenTifinDailyMenuId from kitchenTifinDailyMenuTbl where KitchenMenuid=@kmid and MenuDate=@mdate", con);
            cmd.Parameters.AddWithValue("@kmid", DropkitchenmenuId.Text);
            cmd.Parameters.AddWithValue("@mdate", txtmenudate.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                Response.Write("<script>alert('You have already added a menu for this date.')</script>");
            }
            else
            {
                mycon();
                cmd = new SqlCommand("insert into kitchenTifinDailyMenuTbl values(@kmid,@mnd,@mdate,@ver,@active,@date)", con);

                cmd.Parameters.AddWithValue("@kmid", DropkitchenmenuId.Text);
                cmd.Parameters.AddWithValue("@mnd", txtmenudescription.Text);
                cmd.Parameters.AddWithValue("@mdate", txtmenudate.Text);
                cmd.Parameters.AddWithValue("@ver", 0);
                cmd.Parameters.AddWithValue("@active", 1);
                cmd.Parameters.AddWithValue("@date", System.DateTime.Now.ToString());

                cmd.ExecuteNonQuery();
                
                Response.Write("<script>alert('Daily Menu added successfully.');window.location='/kitchenpatner/AdddailymenuList.aspx';</script>");

                

                con.Close();
                con.Dispose();
                cmd.Dispose();

                
            }

        }
    }
}