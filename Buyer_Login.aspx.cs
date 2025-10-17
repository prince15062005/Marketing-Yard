using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace Marketing_Yard
{
    public partial class Buyer_Login1 : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString; // Connection String

        SqlConnection con;  // Connection object
        SqlDataAdapter da; // Container object
        DataSet ds; // Run Time Container
        SqlCommand cmd; // Insert, Update, Delete
        int i;
        protected void Page_Load(object sender, EventArgs e)
        {
            getcon();
        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            if (email.Text != null && password.Text != null)
            {
                cmd = new SqlCommand("select count(*) from buyer_reg_tbl where Email='" + email.Text + "'and Password='" + password.Text + "'", con);
                i = Convert.ToInt32(cmd.ExecuteScalar());

                if (i > 0)
                {
                    Session["user"] = email.Text;
                    Response.Redirect("Buyer/buyerdashboard.aspx");
                }
            }
        }
    }
}