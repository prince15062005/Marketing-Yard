using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Marketing_Yard.Buyer
{
    public partial class cart : System.Web.UI.Page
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
            fill_grid();
        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }
        void fill_grid()
        {
            getcon();
            da = new SqlDataAdapter("Select * from buyer_reg_tbl where Email ='" + Session["user"] + "'", con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                int uid = Convert.ToInt16(ds.Tables[0].Rows[0][0]);
                da = new SqlDataAdapter("select *, (Crop_Price * Crop_Quantity) as Total from cart_tbl where Crop_cart_Id = '" + uid + "'", con);
                ds = new DataSet();
                da.Fill(ds);

                gvCart.DataSource = ds;
                gvCart.DataBind();

                decimal finalTotal = 0;
                foreach (DataRow dr in ds.Tables[0].Rows)
                {
                    if (dr["Total"] != DBNull.Value)
                        finalTotal += Convert.ToDecimal(dr["Total"]);
                }

                lblFinalTotal.Text = "Final Total: ₹" + finalTotal.ToString("0.00");
            }
            else
            {
                gvCart.DataSource = null;
                gvCart.DataBind();
                lblFinalTotal.Text = "Final Total: ₹0.00";
            }
        }
        protected void txtUpdateCart_Click(object sender, EventArgs e)
        {
          
        }

        protected void gvCart_RowCommand1(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Remove")
            {
                getcon();
                ds = new DataSet();
                da = new SqlDataAdapter("Select * from buyer_reg_tbl where email ='" + Session["user"] + "'", con);
                da.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    int uid = Convert.ToInt16(ds.Tables[0].Rows[0][0]);
                    int prodCartId = Convert.ToInt32(e.CommandArgument);

                    // ✅ Delete record (no syntax change)
                    cmd = new SqlCommand("Delete from cart_tbl where Crop_cart_Id = '" + prodCartId + "' AND User_Cart_Id = '" + uid + "'", con);
                    cmd.ExecuteNonQuery();

                    fill_grid();
                }
                else
                {
                    Response.Redirect("Login.aspx");
                }
            }
        }

        protected void txtUpdateCart_Click1(object sender, EventArgs e)
        {
           
        }

        protected void txtUpdateCart_Click2(object sender, EventArgs e)
        {
            getcon();
            ds = new DataSet();
            da = new SqlDataAdapter("Select * from buyer_reg_tbl where email ='" + Session["user"] + "'", con);
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                int uid = Convert.ToInt16(ds.Tables[0].Rows[0][0]); // Fetch userID

                foreach (GridViewRow row in gvCart.Rows)
                {
                    if (row.RowType == DataControlRowType.DataRow && row.RowIndex < gvCart.DataKeys.Count)
                    {
                        int prodCartId = Convert.ToInt32(gvCart.DataKeys[row.RowIndex].Value);
                        TextBox txtQty = (TextBox)row.FindControl("txtQuantity");

                        int quantity = 1;
                        int.TryParse(txtQty.Text, out quantity);
                        if (quantity < 1) quantity = 1;

                        // ✅ Update cart quantity using your string SQL syntax
                        cmd = new SqlCommand("Update cart_tbl SET Crop_Quantity = '" + quantity + "' where User_Cart_Id = '" + uid + "' AND Crop_cart_Id = '" + prodCartId + "'", con);
                        cmd.ExecuteNonQuery();
                    }
                }
                fill_grid();
            }
            else
            {
                Response.Redirect("Login.aspx");
            }
        }

        protected void gvCart_RowCommand(object sender, GridViewCommandEventArgs e)
        {
           
        }
    }
}