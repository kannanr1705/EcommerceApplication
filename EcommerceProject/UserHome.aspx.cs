using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class UserHome : System.Web.UI.Page
    {
        DBConnection conn = new DBConnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["userid"] == null || string.IsNullOrEmpty(Session["userid"].ToString()))
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                var query = "select * from Category where CategoryStatus = 'Available'";
                var result = conn.fn_adapter(query);

                DataList1.DataSource = result;
                DataList1.DataBind();
            }
        }

        protected void imgCategory_Command(object sender, CommandEventArgs e)
        {
            var cid = Convert.ToInt32(e.CommandArgument);
            Session["categoryid"] = cid;

            Response.Redirect("ViewAllProducts.aspx");
        }
    }
}