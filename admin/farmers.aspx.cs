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
    public partial class farmers : System.Web.UI.Page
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
            FillGrid();
        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }
        void FillGrid()
        {
            getcon();
            da = new SqlDataAdapter("select * from frm_reg_tbl", con);
            ds = new DataSet();
            da.Fill(ds);

            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}