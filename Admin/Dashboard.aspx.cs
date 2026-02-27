using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_Dashboard : System.Web.UI.Page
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
    void fillgrid()
    {

        mycon();
        cmd = new SqlCommand("Select * from OrderTbl where CAST(OrderDate as date) = CAST(getdate() as date)", con);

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
    void fillgrid1()
    {
        mycon();
        cmd = new SqlCommand("Select * from PaymentTbl where CAST(TransactionDate as date) = CAST(getdate() as date)", con);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        GridView2.DataSource = ds;
        GridView2.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["AUser"] == null)
        {
            Response.Redirect("~/Admin/Login.aspx");
        }
        else
        {
            if (!IsPostBack)
            {
                mycon();
                cmd = new SqlCommand("select count(*) from UserTbl where  UserType = 1", con);
                lblCustomersCount.InnerHtml = cmd.ExecuteScalar().ToString();

                cmd = new SqlCommand("select count(*) from UserTbl where  UserType = 2", con);
                lblchefsCount.InnerHtml = cmd.ExecuteScalar().ToString();

                cmd = new SqlCommand("select count(*) from FoodTypeTbl", con);
                lblfoodsCount.InnerHtml = cmd.ExecuteScalar().ToString();

                cmd = new SqlCommand("select count(*) from OrderTbl  where CAST(OrderDate as date) = CAST(getdate() as date)", con);
                lblnewOrders.InnerHtml = cmd.ExecuteScalar().ToString();

                cmd = new SqlCommand("select count(*) from OrderTbl where  OrderStatus=1", con);
                lblactiveOrders.InnerHtml = cmd.ExecuteScalar().ToString();

                int currentyear=DateTime.Now.Year;
                DateTime dt1;
                DateTime dt2;

                if(DateTime.Now.Month >=4)
                {
                    dt1 = new DateTime(currentyear, 4, 1);
                    dt2 = new DateTime(currentyear + 1, 3, 31);
                }
                else
                {
                    dt1 = new DateTime(currentyear - 1, 4, 1);
                    dt2 = new DateTime(currentyear, 3, 31);
                }

              
                cmd = new SqlCommand("select count(*) from OrderTbl where OrderDate between  @dt1 and @dt2", con);
                cmd.Parameters.Add("@dt1", dt1);
                cmd.Parameters.Add("@dt2", dt2);
                lblfinance.InnerHtml = cmd.ExecuteScalar().ToString();

                fillgrid();
                fillgrid1();

                con.Close();
                con.Dispose();
            }
        }
    }
   
}