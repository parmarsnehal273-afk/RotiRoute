using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_KitchancategoryForm : System.Web.UI.Page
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
    void Editdata()
    {
        if (Request.QueryString["kid"] != null)
        {
            btnsave.Text = "Update";
            mycon();
            cmd = new SqlCommand("select * from KitchenCategoryTbl where KitchencategoryId=@id", con);
            cmd.Parameters.AddWithValue("@id", Request.QueryString["kid"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            txtKitchencategory.Text = ds.Tables[0].Rows[0]["kitchenCategory"].ToString();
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
        if (Request.QueryString["kid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Update KitchenCategoryTbl set kitchenCategory=@nm,Status=@st where KitchencategoryId=@kid", con);
            cmd.Parameters.AddWithValue("@kid", Request.QueryString["kid"]);
            cmd.Parameters.AddWithValue("@nm", txtKitchencategory.Text);
            cmd.Parameters.AddWithValue("@st", dropstatus.Text);
            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('Kitchen Category updated successfully.');window.location='/Admin/KitchancategoryList.aspx';</script>");

            con.Close();
            con.Dispose();
            cmd.Dispose();

            
        }
        else
        {
            mycon();
            cmd = new SqlCommand("select KitchencategoryId from KitchenCategoryTbl where kitchenCategory=@nam", con);
            cmd.Parameters.AddWithValue("@nam", txtKitchencategory.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                Response.Write("<script>alert('Your Kitchencategory (" + txtKitchencategory.Text + ") is All Ready Existed.')</script>");
            }
            else
            {
                mycon();
                cmd = new SqlCommand("insert into KitchenCategoryTbl values(@nm,@st)", con);
                cmd.Parameters.AddWithValue("@nm", txtKitchencategory.Text);
                cmd.Parameters.AddWithValue("@st", dropstatus.Text);
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Kitchen Category inserted sucsessfully.');window.location='/Admin/KitchancategoryList.aspx';</script>");

               
                con.Close();
                con.Dispose();
                cmd.Dispose();

                

            }
        }
        
         
    }
}