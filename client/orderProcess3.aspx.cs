using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_orderProcess3 : System.Web.UI.Page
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

    void biil()
    {
       
            if(Request.QueryString["billno"] != null)
            {
                lblbillNo.InnerHtml = Request.QueryString["billno"].ToString();
            }
        



    }

    protected void Page_Load(object sender, EventArgs e)
    {
       if(!IsPostBack)
       {
           biil();
       }
    }
}