using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace Marketing_Yard.Buyer
{
    public partial class buyerdashboard1 : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;

        String fnm;

        PagedDataSource pg;
        int p, row;
        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (Session["user"] == null)
            {
                Response.Redirect("../Buyer_Login.aspx");
            }
            else
            {
                //Label1.Text = (string)Session["user"];
            }
            getcon();
            filllist();
        }
       
            void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }
        protected void lblogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("../Buyer_Login.aspx");
        }

      

       
        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "cmd_view")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                Response.Redirect("viewDetails.aspx?id=" + id);
            }
            else if (e.CommandName == "cmd_add")
            {
                da = new SqlDataAdapter("Select * from buyer_reg_tbl where email ='" + Session["user"] + "'", con);
                ds = new DataSet();
                da.Fill(ds);

                int userid = Convert.ToInt16(ds.Tables[0].Rows[0][0]);
                int prodid = Convert.ToInt32(e.CommandArgument);

                da = new SqlDataAdapter("Select * from AddCrop where Id = '" + prodid + "'", con);
                ds = new DataSet();
                da.Fill(ds);

                string prod_name = ds.Tables[0].Rows[0][1].ToString();
                string prod_price = ds.Tables[0].Rows[0][4].ToString();
               

                int quantity = 1;

                cmd = new SqlCommand("Insert into cart_tbl(User_Cart_Id, Crop_cart_Id,CropType, Crop_Price,Crop_Quantity) values ('" + userid + "','" + prodid + "', '" + prod_name + "','" + prod_price + "','" + quantity + "')", con);
                cmd.ExecuteNonQuery();

            }
        }

        void filllist()
        {
            getcon();
            da = new SqlDataAdapter("select * from AddCrop", con);
            ds = new DataSet();
            da.Fill(ds);

            row = ds.Tables[0].Rows.Count;
            pg = new PagedDataSource();

            pg.AllowPaging = true;
            pg.PageSize = 4;
            pg.CurrentPageIndex = Convert.ToInt32(ViewState["pid"]);

            pg.DataSource = ds.Tables[0].DefaultView;
            DataList1.DataSource = pg;
            DataList1.DataBind();
        }
    }
}