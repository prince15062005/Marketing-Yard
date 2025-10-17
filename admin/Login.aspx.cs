using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Marketing_Yard.admin
{
    public partial class Login1 : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString; // Connection String

        SqlConnection con;  // Connection object
        SqlDataAdapter da; // Container object
        DataSet ds; // Run Time Container
        SqlCommand cmd; // Insert, Update, Delete
        int i;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }
        protected void btnsignin_Click(object sender, EventArgs e)
        {
            if (username.Text != null && password.Text != null)
            {
                getcon();
                cmd = new SqlCommand("select count(*) from AdminUsers where Email='" + username.Text + "'and Password='" + password.Text + "'", con);
                i = Convert.ToInt32(cmd.ExecuteScalar());

                if (i > 0)
                {
                    Session["user"] = username.Text;
                    Response.Redirect("Index.aspx");
                }
            }
        }
    }
}