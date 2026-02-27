using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class kitchenpatner_YearlyReportList : System.Web.UI.Page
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
        if (!IsPostBack)
        {
            if (Session["KUser"] != null)
            {
                fillgrid();

            }
                
            int currentyear = DateTime.Now.Year;

            for (int i = currentyear; i >= 1950; i--)
            {
              dropSelectedYear.Items.Add(new ListItem(i.ToString()));
            }
            dropSelectedYear.SelectedValue = currentyear.ToString();

            
        }
    }
    protected void btnshow_Click(object sender, EventArgs e)
    {
        mycon();
        cmd = new SqlCommand("select OrderId,BillNo,UserId,ShippingId,OrderType,PaymentType,Ispaid,IsAssign,OrderStatus,OrderDate,UpdateDate,totalamount from orderTblView where year(OrderDate)=@year ", con);

        cmd.Parameters.AddWithValue("@year", dropSelectedYear.Text);

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        GridView1.DataSource = ds;
        GridView1.DataBind();
        con.Close();
        con.Dispose();
        da.Dispose();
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