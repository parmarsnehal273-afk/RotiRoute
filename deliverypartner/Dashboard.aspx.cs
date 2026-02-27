using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class deliverypartner_Dashboard : System.Web.UI.Page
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
        cmd = new SqlCommand("Select * from OrderTbl where CAST(OrderDate as date) = CAST(getdate() as date) and OrderStatus=1", con);
      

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
        cmd = new SqlCommand("Select * from OrderTbl where CAST(OrderDate as date) = CAST(getdate() as date) and OrderStatus=2", con);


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
        if (Session["dUser"] == null)
        {
            Response.Redirect("/client/login.aspx");
        }
        else
          {
              if (!IsPostBack)
              {
                  if (Session["dUser"] != null)
                  {
                      mycon();
                      cmd = new SqlCommand("select COUNT(*)from OrderTbl where CAST(OrderDate as date) = CAST(GETDATE() as date)  and OrderStatus=1  ", con);
                      lbldateOrders.InnerHtml = cmd.ExecuteScalar().ToString();

                      cmd = new SqlCommand("select COUNT(*)from OrderTbl where CAST(OrderDate as date) = CAST(GETDATE() as date)  and OrderStatus=2  ", con);
                      lblDeliverOrders.InnerHtml = cmd.ExecuteScalar().ToString();

                      cmd = new SqlCommand("select COUNT(*)from OrderTbl where  CAST(OrderDate as date) = CAST(GETDATE() as date)  and Ispaid = 'True'", con);
                      lblpayment.InnerHtml = cmd.ExecuteScalar().ToString();


                      cmd = new SqlCommand("SELECT COUNT(*) FROM OrderTbl WHERE datepart(WEEK, OrderDate) = datepart(WEEK, GETDATE()) AND year(OrderDate) = year(GETDATE()) and OrderStatus = 1  ", con);
                      lblWeekconfirm.InnerHtml = cmd.ExecuteScalar().ToString();

                      cmd = new SqlCommand("SELECT COUNT(*) FROM OrderTbl WHERE datepart(WEEK, OrderDate) = datepart(WEEK, GETDATE()) AND year(OrderDate) = year(GETDATE()) and OrderStatus = 2 ", con);
                      lblweekdeliver.InnerHtml= cmd.ExecuteScalar().ToString();

                      cmd = new SqlCommand("SELECT COUNT(*) FROM OrderTbl WHERE datepart(WEEK, OrderDate) = datepart(WEEK, GETDATE()) AND year(OrderDate) = year(GETDATE()) and Ispaid = 'True'", con);
                      lblweekpayment.InnerHtml = cmd.ExecuteScalar().ToString();



                      cmd = new SqlCommand("SELECT COUNT(*) FROM OrderTbl WHERE MONTH(OrderDate) = MONTH(GETDATE()) AND YEAR(OrderDate) = YEAR(GETDATE()) and OrderStatus = 1 ", con);
                      lblmonthconfirm.InnerHtml = cmd.ExecuteScalar().ToString();

                      cmd = new SqlCommand("SELECT COUNT(*) FROM OrderTbl WHERE MONTH(OrderDate) = MONTH(GETDATE()) AND YEAR(OrderDate) = YEAR(GETDATE()) and OrderStatus = 2 ", con);
                      lblmonthdeliver.InnerHtml = cmd.ExecuteScalar().ToString();

                      cmd = new SqlCommand("SELECT COUNT(*) FROM OrderTbl WHERE MONTH(OrderDate) = MONTH(GETDATE()) AND YEAR(OrderDate) = YEAR(GETDATE()) and Ispaid = 'True'", con);
                      lblmonthpayment.InnerHtml = cmd.ExecuteScalar().ToString();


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


                      cmd = new SqlCommand("select count(*) from OrderTbl where OrderDate between  @dt1 and @dt2 and OrderStatus=1", con);
                     
                      cmd.Parameters.Add("@dt1", dt1);
                      cmd.Parameters.Add("@dt2", dt2);
                      lblFinancialconfirm.InnerHtml = cmd.ExecuteScalar().ToString();


                      int Currentyear = DateTime.Now.Year;
                      DateTime Dt1;
                      DateTime Dt2;

                      if (DateTime.Now.Month >= 4)
                      {
                          Dt1 = new DateTime(currentyear, 4, 1);
                          Dt2 = new DateTime(currentyear + 1, 3, 31);
                      }
                      else
                      {
                          Dt1 = new DateTime(currentyear - 1, 4, 1);
                          Dt2 = new DateTime(currentyear, 3, 31);
                      }


                      cmd = new SqlCommand("select count(*) from OrderTbl where OrderDate between  @dt1 and @dt2 and OrderStatus=2", con);

                      cmd.Parameters.Add("@dt1", Dt1);
                      cmd.Parameters.Add("@dt2", Dt2);
                      lblFinancialdeliver.InnerHtml = cmd.ExecuteScalar().ToString();


                      int CurreyTyear = DateTime.Now.Year;
                      DateTime DT1;
                      DateTime DT2;

                      if (DateTime.Now.Month >= 4)
                      {
                          DT1 = new DateTime(currentyear, 4, 1);
                          DT2 = new DateTime(currentyear + 1, 3, 31);
                      }
                      else
                      {
                          DT1 = new DateTime(currentyear - 1, 4, 1);
                          DT2 = new DateTime(currentyear, 3, 31);
                      }


                      cmd = new SqlCommand("select count(*) from OrderTbl where OrderDate between  @dt1 and @dt2 and Ispaid = 'True'", con);

                      cmd.Parameters.Add("@dt1", DT1);
                      cmd.Parameters.Add("@dt2", DT2);
                      lblFinancialpayment.InnerHtml = cmd.ExecuteScalar().ToString();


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