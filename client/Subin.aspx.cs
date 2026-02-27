using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_Subin : System.Web.UI.Page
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
    
    void fillrept()
    {

        mycon();
        if (Request.QueryString["kid"] != null)
        {
            cmd = new SqlCommand("Select Kitchenname  from KitchenPartnerTbl Where UserId = @ktid", con);
            cmd.Parameters.AddWithValue("@ktid", Request.QueryString["kid"].ToString());
        }
        else
        {
            cmd = new SqlCommand("Select * from KitchenPartnerTbl", con);
        }

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            lblKitchenName.InnerHtml = ds.Tables[0].Rows[0]["Kitchenname"].ToString();
        }
        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();

      

    }

    void fileRept()
    {
         if (Request.QueryString["FoodType"] != null &&
                 Request.QueryString["CatId"] != null &&
                 Request.QueryString["SubCatId"] != null && Request.QueryString["kid"] != null)
      {


          mycon();
          cmd = new SqlCommand("Select * from kitchenMenuTbl Where  KitchenId IN (SELECT kitchenId FROM kitchenMenuTbl WHERE Foodtypeid = @Foodid and CategoryId = @cid  and SubCategoryId = @subid and kitchenId = @ktid )", con);
          cmd.Parameters.AddWithValue("@Foodid", Request.QueryString["FoodType"].ToString());
          cmd.Parameters.AddWithValue("@cid", Request.QueryString["CatId"].ToString());
          cmd.Parameters.AddWithValue("@subid", Request.QueryString["SubCatId"].ToString());
          cmd.Parameters.AddWithValue("@ktid", Request.QueryString["kid"].ToString());
     
        

          da = new SqlDataAdapter(cmd);
          ds = new DataSet();
          da.Fill(ds);
          Repet1.DataSource = ds;
          Repet1.DataBind();
          con.Close();
          con.Dispose();
          da.Dispose();
          ds.Dispose();
          cmd.Dispose();
      }
    }

    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            if (Request.QueryString["kid"] !=  null)
            {
                Session["Cartkitchen"] = Request.QueryString["kid"].ToString();
            }
            fillrept();
            
            fileRept();
        }


    }
    protected void Repet1_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "AddCart")
        {
            TextBox qty = e.Item.FindControl("textqty") as TextBox;

            if (Session["User"] == null &&  Request.QueryString["SubCatId"] != null)
            {
                Response.Redirect("/client/login.aspx");
            }
            else
            {
                string MenuId = e.CommandArgument.ToString();
                mycon();

                cmd = new SqlCommand("Select * from CartTbl where userid=@uid and kitchenMenuId=@mid", con);
                cmd.Parameters.AddWithValue("@uid", Session["User"]);
                cmd.Parameters.AddWithValue("@mid", MenuId);
                da = new SqlDataAdapter(cmd);
                ds = new DataSet();
                da.Fill(ds);
                if(ds.Tables[0].Rows.Count >  0)
                {
                    cmd = new SqlCommand("update CartTbl set qty=@Qty where userid=@uid and kitchenMenuId=@mid", con);

                    cmd.Parameters.AddWithValue("@Qty", qty.Text);
                    cmd.Parameters.AddWithValue("@uid", Session["User"]);
                    cmd.Parameters.AddWithValue("@mid", MenuId);

                    cmd.ExecuteNonQuery();

                }
                else { 


                Random r = new Random();
                string password = r.Next(100000, 999999) + DateTime.Now.ToString("yyyyMMddhhssmmffffff");

                   cmd = new SqlCommand("insert into CartTbl values(@uniqid,@userid,@kid,@ktcid,@qty,@edt)", con);
                    cmd.Parameters.AddWithValue("@uniqid", password);
                    cmd.Parameters.AddWithValue("@userid", Session["User"].ToString());
                    cmd.Parameters.AddWithValue("@kid", Request.QueryString["kid"].ToString());
                    cmd.Parameters.AddWithValue("@ktcid", MenuId);
                    cmd.Parameters.AddWithValue("@qty", qty.Text);
                    cmd.Parameters.AddWithValue("@edt", System.DateTime.Now.ToString());

                    cmd.ExecuteNonQuery();
                }

                    con.Close();
                    con.Dispose();
                    cmd.Dispose();
                    Response.Write("<script>alert('Menu item sucessfully added to your cart = " + MenuId + "')</script>");
                
            }
           
        }


        
    }




   
    protected void menusubscription_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["FoodType"] != null &&
                Request.QueryString["CatId"] != null &&
                Request.QueryString["SubCatId"] != null && Request.QueryString["kid"] != null)
        {


            mycon();
            cmd = new SqlCommand("Select * from kitchenMenuTbl Where  KitchenId IN (SELECT kitchenId FROM kitchenMenuTbl WHERE Foodtypeid = @Foodid and CategoryId = @cid  and SubCategoryId = @subid and kitchenId = @ktid ) and MenuSubscription = 'True'", con);
            cmd.Parameters.AddWithValue("@Foodid", Request.QueryString["FoodType"].ToString());
            cmd.Parameters.AddWithValue("@cid", Request.QueryString["CatId"].ToString());
            cmd.Parameters.AddWithValue("@subid", Request.QueryString["SubCatId"].ToString());
            cmd.Parameters.AddWithValue("@ktid", Request.QueryString["kid"].ToString());



            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            Repet1.DataSource = ds;
            Repet1.DataBind();
            con.Close();
            con.Dispose();
            da.Dispose();
            ds.Dispose();
            cmd.Dispose();
        }
    }
    protected void menudescription_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["FoodType"] != null &&
               Request.QueryString["CatId"] != null &&
               Request.QueryString["SubCatId"] != null && Request.QueryString["kid"] != null)
        {


            mycon();
            cmd = new SqlCommand("Select * from kitchenMenuTbl Where  KitchenId IN (SELECT kitchenId FROM kitchenMenuTbl WHERE Foodtypeid = @Foodid and CategoryId = @cid  and SubCategoryId = @subid and kitchenId = @ktid ) and MenuSubscription = 'False'", con);
            cmd.Parameters.AddWithValue("@Foodid", Request.QueryString["FoodType"].ToString());
            cmd.Parameters.AddWithValue("@cid", Request.QueryString["CatId"].ToString());
            cmd.Parameters.AddWithValue("@subid", Request.QueryString["SubCatId"].ToString());
            cmd.Parameters.AddWithValue("@ktid", Request.QueryString["kid"].ToString());



            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            Repet1.DataSource = ds;
            Repet1.DataBind();
            con.Close();
            con.Dispose();
            da.Dispose();
            ds.Dispose();
            cmd.Dispose();
        }
    }
}