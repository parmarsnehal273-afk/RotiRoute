using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_Default : System.Web.UI.Page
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
        
        double GrandTotal = 0, Discount, NetTotal;
        int kid = 0;

        if (Session["cartKitchen"] != null)
        {
            kid = Convert.ToInt32(Session["cartKitchen"].ToString());
        }
        mycon();
        cmd = new SqlCommand("Select * from CartTblView Where UserId = @ktcid and KitchenId=@kid", con);
        cmd.Parameters.AddWithValue("@ktcid", Session["User"].ToString());
        cmd.Parameters.AddWithValue("@kid", kid);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {


            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                GrandTotal += Convert.ToDouble(ds.Tables[0].Rows[i]["Total"].ToString());
            }




            Discount = GrandTotal * 5 / 100;
            NetTotal = GrandTotal - Discount;
            lblGrandTotal.InnerHtml = GrandTotal.ToString();
            lblDiscount.InnerHtml = "-₹" + Discount;
            lblNetTotal.InnerHtml = "₹" + NetTotal;
            lblDiscount2.InnerHtml = "₹" + Discount;
        }

        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();


        /*   else
           {
               Response.Redirect("~/client/login.aspx");
           }*/

    }



    void lbl()
    {
        mycon();
        if (Session["User"] != null)
        {
            cmd = new SqlCommand("select * from shippingtbleView where UserId=@utid", con);
            cmd.Parameters.AddWithValue("@utid", Session["User"].ToString());
        }

        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {

            lblName.Text = ds.Tables[0].Rows[0]["FullName"].ToString();
            lblPhone.Text = ds.Tables[0].Rows[0]["MobileNo"].ToString();
            lblpin.Text = ds.Tables[0].Rows[0]["Pincode"].ToString();
            lbllocl.Text = ds.Tables[0].Rows[0]["Locality"].ToString();
            lbladdres.Text = ds.Tables[0].Rows[0]["Address"].ToString();
            lblcity.Text = ds.Tables[0].Rows[0]["city"].ToString();
            lblarea.Text = ds.Tables[0].Rows[0]["Area"].ToString();
            lblnear.Text = ds.Tables[0].Rows[0]["NearLandMark"].ToString();
            lbladdresstype.Text = ds.Tables[0].Rows[0]["AddressType"].ToString();


        }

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
            fillrept();
            lbl();
            data();


        }
    }

    void data()
    {
        if (Session["User"] != null)
        {
            mycon();

            cmd = new SqlCommand("select * from CartTblView where UserId=@tid", con);
            cmd.Parameters.AddWithValue("@tid", Session["User"].ToString());
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);

            amount.Text = ds.Tables[0].Rows[0]["GrandTotal"].ToString();

            con.Close();
            con.Dispose();
            da.Dispose();
            ds.Dispose();
            cmd.Dispose();
        }


    }



    protected void btnPlaceOrder_Click(object sender, EventArgs e)
    {

        
      

        int kid = 0;

        if (Session["cartKitchen"] != null)
        {
            kid = Convert.ToInt32(Session["cartKitchen"].ToString());
        }



      
        Random r = new Random();
       string billno = r.Next(100000, 999999).ToString() + DateTime.Now.ToString("yyyyMMddhhssmmffffff");

       string total = lblNetTotal.InnerHtml;
       total = total.Replace("₹", "").Trim();

      
       
            mycon();

            cmd = new SqlCommand("insert into OrderTbl values(@billno,@ktcid,@uid,@sid,@ordertype,@paymenttype,@ispaid,@isAasign,@orderstatus,@orderdate,@updatedate,@totalamount)", con);
            cmd.Parameters.AddWithValue("@billno", billno);
            cmd.Parameters.AddWithValue("@ktcid", kid);
            cmd.Parameters.AddWithValue("@uid", Session["User"].ToString());
            cmd.Parameters.AddWithValue("@sid", Request.QueryString["sid"].ToString());
            cmd.Parameters.AddWithValue("@ordertype", "Tiffin");
            cmd.Parameters.AddWithValue("@paymenttype", true);
            cmd.Parameters.AddWithValue("@ispaid", true);

            cmd.Parameters.AddWithValue("@isAasign", 0);
            cmd.Parameters.AddWithValue("@orderstatus", 0);

            cmd.Parameters.AddWithValue("@orderdate", System.DateTime.Now.ToString());
            cmd.Parameters.AddWithValue("@updatedate", System.DateTime.Now.ToString());
          //  cmd.Parameters.AddWithValue("@totalamount", Convert.ToInt32(lblNetTotal.InnerHtml));
            cmd.Parameters.AddWithValue("@totalamount",total);
            cmd.ExecuteNonQuery();

         
        

            cmd = new SqlCommand("select max(OrderId) AS OrderId from OrderTbl", con);
            var Id = cmd.ExecuteScalar();


            lbl1.Text = Id.ToString();

         

          mycon();
          cmd = new SqlCommand("Select * from CartTblView Where UserId = @ktcid and KitchenId=@kid", con);
          cmd.Parameters.AddWithValue("@ktcid", Session["User"].ToString());
          cmd.Parameters.AddWithValue("@kid", kid);
          da = new SqlDataAdapter(cmd);
          ds = new DataSet();
          da.Fill(ds);

          for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
          {
              mycon();
              cmd = new SqlCommand("insert into InstaOrderDetailTbl values(@oid,@kmid,@price,@oty,@totalamount)", con);
              cmd.Parameters.AddWithValue("@oid", Id);
              cmd.Parameters.AddWithValue("@kmid",ds.Tables[0].Rows[i]["kitchenMenuid"].ToString());
              cmd.Parameters.AddWithValue("@price", ds.Tables[0].Rows[i]["Price"].ToString());
              cmd.Parameters.AddWithValue("@oty", ds.Tables[0].Rows[i]["Qty"].ToString());
              cmd.Parameters.AddWithValue("@totalamount", ds.Tables[0].Rows[i]["Total"].ToString());
              cmd.ExecuteNonQuery();



             
          }

          mycon();
          cmd = new SqlCommand("Delete CartTbl where UserId=@ktcid and KitchenId=@kid", con);
          cmd.Parameters.AddWithValue("@ktcid", Session["User"].ToString());
          cmd.Parameters.AddWithValue("@kid", kid);
          cmd.ExecuteNonQuery();
        
        

          con.Close();
          con.Dispose();
          da.Dispose();
          ds.Dispose();
          cmd.Dispose();


        
       
            Response.Write("<script>alert('data successfully store')</script>");

            Response.Redirect("orderProcess3.aspx?oid="+ Id +"&billno=" + billno);
        
        

    }


  
    protected void LinkButton1_Click1(object sender, EventArgs e)
    {

        int kid = 0;

        if (Session["cartKitchen"] != null)
        {
            kid = Convert.ToInt32(Session["cartKitchen"].ToString());
        }




        Random r = new Random();
        string billno = r.Next(100000, 999999).ToString() + DateTime.Now.ToString("yyyyMMddhhssmmffffff");

        string total = lblGrandTotal.InnerHtml;
        total = total.Replace("₹", "").Trim();



        mycon();

        cmd = new SqlCommand("insert into OrderTbl values(@billno,@ktcid,@uid,@sid,@ordertype,@paymenttype,@ispaid,@IsAasign,@orderstatus,@orderdate,@updatedate,@totalamount)", con);
        cmd.Parameters.AddWithValue("@billno", billno);
        cmd.Parameters.AddWithValue("@ktcid", kid);
        cmd.Parameters.AddWithValue("@uid", Session["User"].ToString());
        cmd.Parameters.AddWithValue("@sid", Request.QueryString["sid"].ToString());
        cmd.Parameters.AddWithValue("@ordertype", "Tiffin");
        cmd.Parameters.AddWithValue("@paymenttype", true);
        cmd.Parameters.AddWithValue("@ispaid", true);
        cmd.Parameters.AddWithValue("@orderstatus", 0);
        cmd.Parameters.AddWithValue("@IsAasign", 0);

        cmd.Parameters.AddWithValue("@orderdate", System.DateTime.Now.ToString());
        cmd.Parameters.AddWithValue("@updatedate", System.DateTime.Now.ToString());
        //  cmd.Parameters.AddWithValue("@totalamount", Convert.ToInt32(lblNetTotal.InnerHtml));
        cmd.Parameters.AddWithValue("@totalamount", total);
        cmd.ExecuteNonQuery();




        cmd = new SqlCommand("select max(OrderId) AS OrderId from OrderTbl", con);
        var Id = cmd.ExecuteScalar();


        lbl1.Text = Id.ToString();



        mycon();
        cmd = new SqlCommand("Select * from CartTblView Where UserId = @ktcid and KitchenId=@kid", con);
        cmd.Parameters.AddWithValue("@ktcid", Session["User"].ToString());
        cmd.Parameters.AddWithValue("@kid", kid);
        da = new SqlDataAdapter(cmd);
        ds = new DataSet();
        da.Fill(ds);

        for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
        {
            mycon();
            cmd = new SqlCommand("insert into InstaOrderDetailTbl values(@oid,@kmid,@price,@oty,@totalamount)", con);
            cmd.Parameters.AddWithValue("@oid", Id);
            cmd.Parameters.AddWithValue("@kmid", ds.Tables[0].Rows[i]["kitchenMenuid"].ToString());
            cmd.Parameters.AddWithValue("@price", ds.Tables[0].Rows[i]["Price"].ToString());
            cmd.Parameters.AddWithValue("@oty", ds.Tables[0].Rows[i]["Qty"].ToString());
            cmd.Parameters.AddWithValue("@totalamount", ds.Tables[0].Rows[i]["Total"].ToString());
            cmd.ExecuteNonQuery();




        }





     
        string path = "";
        mycon();
        cmd = new SqlCommand("insert into PaymentTbl values(@oid,@Tno,@Tdate,@Screenshort,@mobile,@Amount,@isApprove)", con);
        cmd.Parameters.AddWithValue("@oid", Id);
        cmd.Parameters.AddWithValue("@Tno",Tno.Text);
        cmd.Parameters.AddWithValue("@Tdate",Tdate.Text);
        if(FileUpload1.HasFile)
        {
            FileUpload1.SaveAs(Server.MapPath("~/img/" + FileUpload1.FileName));
            path = "~/img/" + FileUpload1.FileName;
        }
        cmd.Parameters.AddWithValue("@Screenshort", path);
        cmd.Parameters.AddWithValue("@mobile",Tmbo.Text);

        cmd.Parameters.AddWithValue("@Amount", amount.Text);
        cmd.Parameters.AddWithValue("@isApprove",true);

        cmd.ExecuteNonQuery();


        mycon();
        cmd = new SqlCommand("Delete CartTbl where UserId=@ktcid and KitchenId=@kid", con);
        cmd.Parameters.AddWithValue("@ktcid", Session["User"].ToString());
        cmd.Parameters.AddWithValue("@kid", kid);
        cmd.ExecuteNonQuery();



        con.Close();
        con.Dispose();
        da.Dispose();
        ds.Dispose();
        cmd.Dispose();




        Response.Write("<script>alert('data successfully store')</script>");

     /*   Response.Redirect("orderProcess3.aspx?oid=" + Id + "&billno=" + billno); */

        Response.Redirect("orderProcess3.aspx?oid=" + Id + "&billno=" + billno);
        
        
        

    }
    protected void CustomValidator4_ServerValidate(object source, ServerValidateEventArgs args)
    {
        Int64 size = FileUpload1.FileContent.Length / 1024;
        if (size > 20480)
        {
            args.IsValid = false;
        }
        else
        {
            args.IsValid = true;
        }
    }
}