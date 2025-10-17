using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Marketing_Yard.Buyer
{
    public partial class buyerdashboard : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void lblogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("../Buyer_Login.aspx");
        }
    }
}