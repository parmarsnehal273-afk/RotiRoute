using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_Financeyearlist : System.Web.UI.Page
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

    void fillgrid()
    {

        mycon();
        cmd = new SqlCommand("select * from OrderTbl", con);

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        GridView1.DataSource = ds;
        GridView1.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["User"] != null)
            {
                fillgrid();

            }
            /*else
            {
                Response.Redirect("~/client/login.aspx");
            }*/
            int currentyear = DateTime.Now.Year;
            if (DateTime.Now.Month < 4)
            {
                currentyear--;
            }
            for (int i = currentyear; i >= 1950; i--)
            {
                string fy = i + "-" + (i + 1);
                dropselectedfinancial.Items.Add(fy);
            }

        }
    }
    protected void btnshow_Click(object sender, EventArgs e)
    {
        string s1 = dropselectedfinancial.Text;
        string[] s2 = s1.Split('-');

        string d1 = "01-April-" + s2[0];
        string d2 = "31-March-" + s2[1];


      
        mycon();
        cmd = new SqlCommand(" select * from OrderTbl where OrderStatus = 2 and OrderDate between @d1 and @d2", con);
      
        cmd.Parameters.AddWithValue("@d1", d1);
        cmd.Parameters.AddWithValue("@d2", d2);


        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        GridView1.DataSource = ds;
        GridView1.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
    }
}