using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net;
using System.Security.Policy;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace Marketing_Yard
{
    public partial class farmerdashboard1 : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString; // Connection String

        SqlConnection con;  // Connection object
        SqlDataAdapter da; // Container object
        DataSet ds; // Run Time Container
        SqlCommand cmd; // Insert, Update, Delete

        protected void Page_Load(object sender, EventArgs e)
        {
            getcon();
            if (Session["user"] == null)
            {
                Response.Redirect("../farmerlogin.aspx");
            }
            else
            {
                //Label1.Text = (string)Session["user"];
            }
        }
        void getcon()
        {
            con = new SqlConnection(s); 
            con.Open();
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("../farmerlogin.aspx");
        }

        protected void btnaddcrop_Click(object sender, EventArgs e)
        {
            if (btnaddcrop.Text == "Add Crop")
            {
                getcon();
                cmd = new SqlCommand("insert into AddCrop(Croptype,Variety,Quantity,Priceperkg,Harvestdate,Location,Description) values('" + croptype.SelectedValue + "','" + variety.Text + "','" + quantity.Text + "','" + priceperkg.Text + "','" + harvestdate.Text + "','" + location.Text + "','" + description.Text + "')", con);
                cmd.ExecuteNonQuery();
                
            }
        }
    }
}