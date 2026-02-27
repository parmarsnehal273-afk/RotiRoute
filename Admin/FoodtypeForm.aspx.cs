using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_FoodtypeForm : System.Web.UI.Page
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
    void Editdata()
    {
        if (Request.QueryString["fid"] != null)
        {
            btnsave.Text = "Update";
            mycon();
            cmd = new SqlCommand("select * from FoodTypeTbl where Foodtypeid=@id", con);
            cmd.Parameters.AddWithValue("@id", Request.QueryString["fid"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            txtfoodtype.Text = ds.Tables[0].Rows[0]["Foodtype"].ToString();
            dropstatus.Text = ds.Tables[0].Rows[0]["Status"].ToString();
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
            Editdata();
        }
    }
    protected void btnsave_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["fid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Update FoodTypeTbl set Foodtype=@nm,Status=@st where Foodtypeid=@fid", con);
            cmd.Parameters.AddWithValue("@fid", Request.QueryString["fid"]);
            cmd.Parameters.AddWithValue("@nm", txtfoodtype.Text);
            cmd.Parameters.AddWithValue("@st", dropstatus.Text);
            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('FoodType updated successfully.');window.location='/Admin/FoodtypeList.aspx';</script>");
            
            con.Close();
            con.Dispose();
            cmd.Dispose();

           
        }
        else
        {
            mycon();
            cmd = new SqlCommand("select Foodtypeid from FoodTypeTbl where Foodtype=@nam", con);
            cmd.Parameters.AddWithValue("@nam", txtfoodtype.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                Response.Write("<script>alert('Your Foodtype (" + txtfoodtype.Text + ") is All Ready Existed.')</script>");
            }
            else
            {
                mycon();
                cmd = new SqlCommand("insert into FoodTypeTbl values(@nm,@st)", con);
                cmd.Parameters.AddWithValue("@nm", txtfoodtype.Text);
                cmd.Parameters.AddWithValue("@st", dropstatus.Text);
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('FoodType inserted sucsessfully.');window.location='/Admin/FoodtypeList.aspx';</script>");

                
                con.Close();
                con.Dispose();
                cmd.Dispose();

               

            }
        }
      
        
    }
}