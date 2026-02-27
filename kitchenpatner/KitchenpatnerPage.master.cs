using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class kitchenpatner_KitchenpatnerPage : System.Web.UI.MasterPage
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
    void fillname()
    {
        if (Session["KUser"] != null)
        {
            BeforLogin.Visible = false;
            AferLogin.Visible = true;

            mycon();
            cmd = new SqlCommand("select UserName,Email from UserTbl where UserId=@Uid", con);
            cmd.Parameters.AddWithValue("@Uid", Session["KUser"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            
            if (ds.Tables[0].Rows.Count > 0)
            {
                hedname.InnerHtml = ds.Tables[0].Rows[0]["UserName"].ToString();
                lblname.InnerHtml = ds.Tables[0].Rows[0]["UserName"].ToString();
            }
            con.Close();
            con.Dispose();
            ds.Dispose();
            da.Dispose();
        }
        else
        {
            BeforLogin.Visible = true;
            AferLogin.Visible = false;
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {

        if (Session["KUser"] != null)
        {
            fillname();
        }
        else
        {
            Response.Redirect("~/client/login.aspx");
        }
    }
    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        Session.Abandon();
        Response.Redirect("~/client/login.aspx");
    }
    protected void lnkchangepass_Click(object sender, EventArgs e)
    {
        
    }
    protected void linkctpf_Click(object sender, EventArgs e)
    {
        
        Response.Redirect("~/kitchenpatner/CreateprofileForm.aspx");
    }
}
