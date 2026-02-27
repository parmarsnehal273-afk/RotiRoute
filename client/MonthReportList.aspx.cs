using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_MonthReportList : System.Web.UI.Page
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
           

        }
    }
    protected void btnshow_Click(object sender, EventArgs e)
    {
        mycon();
        cmd = new SqlCommand("select * from OrderTbl where OrderStatus = 2 and Month(OrderDate) = @month and year(OrderDate) = @year ", con);

        DateTime d = Convert.ToDateTime(selectmonth.Text);
        cmd.Parameters.AddWithValue("@month", d.Month);
        cmd.Parameters.AddWithValue("@year", d.Year);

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