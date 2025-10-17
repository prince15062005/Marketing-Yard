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

namespace Marketing_Yard
{
    public partial class Buyer_reg : System.Web.UI.Page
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

        protected void CheckBoxList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
        void clear()
        {
            name.Text = " ";
            email.Text = " ";
            phone.Text = " ";
            password.Text = " ";
            address.Text = " ";
            confirmpassword.Text = " ";
            businessname.Text = " ";
            city.Text = " ";
            pincode.Text = " ";
            monthlyrequirement.Text = " ";
            bankaccount.Text = " ";
            ifccode.Text = " ";
        }
        protected void btnreg_Click(object sender, EventArgs e)
        {
            if (btnreg.Text == "Register as Buyer")
            {
                getcon();
                cmd = new SqlCommand("insert into buyer_reg_tbl(Name,Email,Phone,Password,Business_name,Business_type,Address,City,District,Pincode,Gst_number,Crop_type,Monthily_requirmnet,Back_account,Ifccode) values('" + name.Text+"','"+email.Text+"','"+phone.Text+"','" + password.Text + "','" + businessname.Text + "','" + businesstype.SelectedValue + "','" + address.Text + "','" + city.Text + "','" + district.SelectedValue + "','" + pincode.Text + "','" + gstnumber.Text + "','" + CheckBoxList1.SelectedValue + "','" + monthlyrequirement.Text + "','" + bankaccount.Text + "','" + ifccode.Text + "')", con);
                cmd.ExecuteNonQuery();
                clear();
            }
        }
    }
}