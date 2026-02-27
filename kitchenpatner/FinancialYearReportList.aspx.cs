using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class kitchenpatner_FinancialYearReportList : System.Web.UI.Page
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
        cmd = new SqlCommand("Select * from orderTblView Where kitchenId=@kid", con);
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
    protected void Page_Load(object sender, EventArgs e)
    {
        /*string s1 = "2025-2026";
        string[] s2 = s1.Split('-');

        string date1 = "01-04-" + s2[0];
        string date2 = "31-03-" + s2[1];*/
            
       

        if (!IsPostBack)
        {
            if (Session["KUser"] != null)
            {
                fillgrid();

            }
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
        /*if (!IsPostBack)
        {

            int currentyear = DateTime.Now.Year;

            if(DateTime.Now.Month < 4)
            {
                currentyear--;
            }
            for(int i=currentyear; i >=1950;i--)
            {
                string fy = i + "-" + (i + 1).ToString().Substring(2);
                dropselectedfinancial.Items.Add(fy);
            }
        }*/
    }

   
    protected void btnshow_Click(object sender, EventArgs e)
    {
        string s1 = dropselectedfinancial.Text;
        string[] s2 = s1.Split('-');

        string dt1 = "01-April-" + s2[0];
        string dt2 = "31-March-" + s2[1];

        mycon();
        cmd = new SqlCommand("select OrderId,BillNo,UserId,ShippingId,OrderType,PaymentType,Ispaid,IsAssign,OrderStatus,OrderDate,UpdateDate,totalamount from orderTblView where OrderDate between @dt1 and @dt2", con);
        cmd.Parameters.AddWithValue("@dt1",dt1);
        cmd.Parameters.AddWithValue("@dt2", dt2);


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
    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Del")
        {
            mycon();
            cmd = new SqlCommand("Delete OrderTbl where OrderId=@oid", con);
            cmd.Parameters.AddWithValue("@oid", e.CommandArgument.ToString());
            cmd.ExecuteNonQuery();
            con.Close();
            con.Dispose();
            cmd.Dispose();
            fillgrid();
        }
    }
}