using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class kitchenpatner_Dashboard : System.Web.UI.Page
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
        string kid = Session["KUser"].ToString();
        mycon();
        cmd = new SqlCommand("Select * from OrderTbl where CAST(OrderDate as date) = CAST(getdate() as date) and kitchenId=@kid", con);
        cmd.Parameters.AddWithValue("@kid", kid);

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
        string kid = Session["KUser"].ToString();        
        mycon();
        cmd = new SqlCommand("select pt.*,ot.KitchenId from PaymentTbl as pt left outer join OrderTbl as ot on pt.OrderId = ot.OrderId where CAST(TransactionDate as date) = CAST(getdate() as date) and ot.KitchenId=@kid", con);
        cmd.Parameters.AddWithValue("@kid", kid);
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

        if (Session["KUser"] == null)
        {
            Response.Redirect("~/client/login.aspx");
        }
        else
        {
            if (!IsPostBack)
            {
                if (Session["KUser"] != null)
                {
                    string kid = Session["KUser"].ToString();        

                    mycon();
                    cmd = new SqlCommand("select COUNT(*) from UserTbl ut left outer join OrderTbl ot on ut.UserId=ot.UserId where ut.UserType=1 and ot.KitchenId=@kid", con);
                    cmd.Parameters.AddWithValue("@kid", kid);
                    lblCustomersCount.InnerHtml = cmd.ExecuteScalar().ToString();

                    cmd = new SqlCommand("select count(*) from UserTbl ut left outer join OrderTbl ot on ut.UserId=ot.UserId where  ut.UserType = 2 and ot.KitchenId=47", con);
                    cmd.Parameters.AddWithValue("@kid", kid);
                    lblchefsCount.InnerHtml = cmd.ExecuteScalar().ToString();

                    cmd = new SqlCommand("SELECT COUNT(*) AS TotalFoodItem FROM kitchenMenuTbl WHERE KitchenId =@kid", con);
                    cmd.Parameters.AddWithValue("@kid", kid);
                    lblfoodsCount.InnerHtml = cmd.ExecuteScalar().ToString();

                    cmd = new SqlCommand("select count(*) from OrderTbl  where CAST(OrderDate as date) = CAST(getdate() as date) and KitchenId=@kid", con);
                    cmd.Parameters.AddWithValue("@kid", kid);
                    lblnewOrders.InnerHtml = cmd.ExecuteScalar().ToString();

                    cmd = new SqlCommand("select count(*) from OrderTbl where  OrderStatus=1 and KitchenId=@kid", con);
                    cmd.Parameters.AddWithValue("@kid", kid);
                    lblactiveOrders.InnerHtml = cmd.ExecuteScalar().ToString();

                    int currentyear = DateTime.Now.Year;
                    DateTime dt1;
                    DateTime dt2;

                    if (DateTime.Now.Month >= 4)
                    {
                        dt1 = new DateTime(currentyear, 4, 1);
                        dt2 = new DateTime(currentyear + 1, 3, 31);
                    }
                    else
                    {
                        dt1 = new DateTime(currentyear - 1, 4, 1);
                        dt2 = new DateTime(currentyear, 3, 31);
                    }


                    cmd = new SqlCommand("select count(*) from OrderTbl where OrderDate between  @dt1 and @dt2 and KitchenId=@kid ", con);
                    cmd.Parameters.AddWithValue("@kid", kid);
                    cmd.Parameters.Add("@dt1", dt1);
                    cmd.Parameters.Add("@dt2", dt2);
                    lblfinance.InnerHtml = cmd.ExecuteScalar().ToString();

                    fillgrid();
                    fillgrid1();

                    cmd.Dispose();
                    con.Close();
                    con.Dispose();
                }
            }
        }
    }
}