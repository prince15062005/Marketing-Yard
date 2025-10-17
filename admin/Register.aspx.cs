using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Security.Policy;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Marketing_Yard.admin
{
    public partial class Register1 : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString; // Connection String

        SqlConnection con;  // Connection object
        SqlDataAdapter da; // Container object
        DataSet ds; // Run Time Container
        SqlCommand cmd; // Insert, Update, Delete
        String fnm;

        protected void Page_Load(object sender, EventArgs e)
        {
            getcon();
        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }
        void clear()
        {
            fullName.Text = " ";
            email.Text = " ";
            username.Text = " ";
            password.Text = " ";
            confirmPassword.Text = " ";
        }
        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            getcon();

            cmd = new SqlCommand("insert into AdminUsers(FullName,Email,Username,Password)" + "Values('" + fullName.Text + "','" + email.Text + "','" + username.Text + "','" + password.Text + "')", con);
            cmd.ExecuteNonQuery();
            clear();
        }
    }
}