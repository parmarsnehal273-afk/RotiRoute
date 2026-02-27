using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
public partial class Admin_CategoryFormaspx : System.Web.UI.Page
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
        if (Request.QueryString["cid"] != null)
        {
            btnsave.Text = "Update";
            mycon();
            cmd = new SqlCommand("select * from CategoryTbl where CategoryId=@id", con);
            cmd.Parameters.AddWithValue("@id", Request.QueryString["cid"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            txtcategory.Text = ds.Tables[0].Rows[0]["category"].ToString();
            Imgcon.ImageUrl = ds.Tables[0].Rows[0]["Icon"].ToString();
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
        string path = "";
        if (Request.QueryString["cid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Update CategoryTbl set Category=@nm,Icon=@ic,Status=@st where categoryId=@catid", con);
            cmd.Parameters.AddWithValue("@catid", Request.QueryString["cid"]);

            cmd.Parameters.AddWithValue("@nm", txtcategory.Text);
            if (FileUpload1.HasFile)
            {
                FileUpload1.SaveAs(Server.MapPath("~/img/" + FileUpload1.FileName));
                path = "~/img/" + FileUpload1.FileName;
            }
            else
            {
                path = Imgcon.ImageUrl;
            }
            cmd.Parameters.AddWithValue("@ic", path);
            cmd.Parameters.AddWithValue("@st", dropstatus.Text);
            cmd.ExecuteNonQuery();

            Response.Write("<script>alert('Category updated successfully.');window.location='/Admin/CategoryList.aspx';</script>");

            con.Close();
            con.Dispose();
            cmd.Dispose();
           
        }
        else
        {
            mycon();
            cmd = new SqlCommand("select CategoryId from CategoryTbl where category = @nam", con);
            cmd.Parameters.AddWithValue("@nam", txtcategory.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                Response.Write("<script>alert('Your category(" + txtcategory.Text + ") is All Ready Existed.')</script>");
            }
            else
            {
                mycon();
                cmd = new SqlCommand("insert into CategoryTbl values(@nm,@ic,@st)", con);
                cmd.Parameters.AddWithValue("@nm", txtcategory.Text);
                if (FileUpload1.HasFile)
                {
                    FileUpload1.SaveAs(Server.MapPath("~/img/" + FileUpload1.FileName));
                    path = "~/img/" + FileUpload1.FileName;
                }
                cmd.Parameters.AddWithValue("@ic", path);
                cmd.Parameters.AddWithValue("@st", dropstatus.Text);
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Category Created Successfully.');window.location='/Admin/CategoryList.aspx';</script>");

               
                con.Close();
                con.Dispose();
                cmd.Dispose();


            }
        }
        
       
         
    }
    protected void CustomValidator2_ServerValidate(object source, ServerValidateEventArgs args)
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