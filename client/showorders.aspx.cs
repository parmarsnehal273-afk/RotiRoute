using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_showorders : System.Web.UI.Page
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


    void rept()
    {
        
          
                mycon();

                cmd = new SqlCommand("select * from MyOrderView where UserId=@odid", con);
                cmd.Parameters.AddWithValue("@odid", Session["User"].ToString());
            
                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);
                Repeater1.DataSource = ds;
                Repeater1.DataBind();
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
            rept();
        }
    }
    protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
    {

        if (e.CommandName == "ListItemType")
        {

          

            if (Session["User"] == null)
            {
                Response.Redirect("/client/login.aspx");
            }
            else
            {
                string MenuId = e.CommandArgument.ToString();
                mycon();



                mycon();
                cmd = new SqlCommand("Delete OrderTbl where OrderId=@sid", con);
                cmd.Parameters.AddWithValue("@sid", MenuId);
                cmd.ExecuteNonQuery();
                con.Close();
                con.Dispose();
                cmd.Dispose();
                cmd.Dispose();
                rept();
            }
        }
    }
    protected void Repeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        LinkButton CancleOrder = e.Item.FindControl("btnupdate") as LinkButton;
        DateTime createtime = Convert.ToDateTime(DataBinder.Eval(e.Item.DataItem, "OrderDate"));

        if (DateTime.Now>createtime.AddMinutes(10))
        {
            CancleOrder.Visible = false;
        }
    }
}