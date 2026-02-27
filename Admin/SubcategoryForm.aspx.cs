using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class SubcategoryForm : System.Web.UI.Page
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
        cmd = new SqlCommand("Select * from CategoryTbl", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        dropcategoey.DataSource = ds;
        dropcategoey.DataTextField = "Category";
        dropcategoey.DataValueField = "CategoryId";
        dropcategoey.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
        dropcategoey.Items.Insert(0, "----SELECT A VALUE-----");
        dropcategoey.Items[0].Value = "";
    }
    void Editdata()
    {
        if (Request.QueryString["sid"] != null)
        {
            btnsave.Text = "Update";
            mycon();
            cmd = new SqlCommand("select * from SubCategoryTbl where SubCategoryId=@id", con);
            cmd.Parameters.AddWithValue("@id", Request.QueryString["sid"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            txtsubcategory.Text = ds.Tables[0].Rows[0]["Subcategory"].ToString();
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
        if(!IsPostBack)
        {
            fillcatdrop();
        }
    }

    protected void btnsave_Click(object sender, EventArgs e)
    {
        string path = "";
        if (Request.QueryString["sid"] != null)
        {
            mycon();
            cmd = new SqlCommand("Update SubCategoryTbl set Subcategory=@nm,Icon=@ic,Status=@st where SubCategoryId=@sid", con);
            cmd.Parameters.AddWithValue("@sid", Request.QueryString["sid"]);

            cmd.Parameters.AddWithValue("@nm", txtsubcategory.Text);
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

            Response.Write("<script>alert('SubCategory updated successfully.');window.location='/Admin/SubcategoryList.aspx';</script>");


            con.Close();
            con.Dispose();
            cmd.Dispose();

   
        }
        else
        {
            mycon();
            cmd = new SqlCommand("select SubCategoryId from SubCategoryTbl where Subcategory=@nam", con);
            cmd.Parameters.AddWithValue("@nam", txtsubcategory.Text);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                Response.Write("<script>alert('Your subcategory (" + txtsubcategory.Text + ") is All Ready Existed.')</script>");
            }
            else
            {
                mycon();
                cmd = new SqlCommand("insert into SubCategoryTbl values(@cid,@nm,@ic,@st)", con);

                cmd.Parameters.AddWithValue("@nm", txtsubcategory.Text);
                if (FileUpload1.HasFile)
                {
                    FileUpload1.SaveAs(Server.MapPath("~/img/" + FileUpload1.FileName));
                    path = "~/img/" + FileUpload1.FileName;
                }
                cmd.Parameters.AddWithValue("@cid", dropcategoey.Text);
                cmd.Parameters.AddWithValue("@ic", path);
                cmd.Parameters.AddWithValue("@st", dropstatus.Text);
                cmd.ExecuteNonQuery();

                Response.Write("<script>alert('SubCategory Created Successfully.');window.location='/Admin/SubcategoryList.aspx';</script>");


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
