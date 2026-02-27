using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_welcome : System.Web.UI.Page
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
        if (Session["User"] != null)
        {
            

            mycon();
            cmd = new SqlCommand("select UserName from UserTbl where UserId=@Uid", con);
            cmd.Parameters.AddWithValue("@Uid", Session["User"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                lblUser.InnerHtml = ds.Tables[0].Rows[0]["UserName"].ToString();
            }
            con.Close();
            con.Dispose();
            ds.Dispose();
            da.Dispose();
        }
        else
        {
            Response.Redirect("~/client/login.aspx");
        }
        

    }
    protected void Page_Load(object sender, EventArgs e)
    {
        fillname();
    }
    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        Session.Abandon();
        Response.Redirect("~/client/login.aspx");
    }
}