using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace Marketing_Yard
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString; // Connection String

        SqlConnection con;  // Connection object
        SqlDataAdapter da; // Container object
        DataSet ds; // Run Time Container
        SqlCommand cmd; // Insert, Update, Delete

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
            name.Text = " ";
            email.Text = " ";
            phone.Text= " ";
            password.Text = " ";
            address.Text = " ";
            village.Text = " ";
            farmsize.Text = " ";
            cropsgrown.Text = " ";
            experience.Text = " ";
            bankaccount.Text = " ";
            ifsccode.Text = " ";
            confirmpassword.Text = " ";
        }



        protected void btnsub_Click(object sender, EventArgs e)
        {
            if(btnsub.Text == "Register as Farmer")
            {
                getcon();
                cmd = new SqlCommand("insert into AddCrop(Name,Email,Pnumber,Password,Faddress,Village,District,Fsize,Cgrown,Experience,Bankaccount,Ifsccode) values('" + name.Text+"','"+email.Text+"','"+phone.Text+"','"+password.Text+"','"+address.Text+"','"+village.Text+"','"+district.SelectedValue+"','"+farmsize.Text+"','"+cropsgrown.Text+"','"+experience.Text+"','"+bankaccount.Text+"','"+ifsccode.Text+"')",con);
                cmd.ExecuteNonQuery();
                clear();
            }

        }
    }
}