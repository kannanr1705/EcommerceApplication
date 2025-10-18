using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class Products : System.Web.UI.Page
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
                var category = "Select CategoryName from category where category_ID  = " + Convert.ToInt32(Session["categoryid"]) + "";
                var name = conn.fun_scalar(category);

                lblcategoryname.Text = name;

                var query = "Select * from Product where ProductStatus = 'Available' and CategoryID = " + Convert.ToInt32(Session["categoryid"]) + "";
                var result = conn.fn_adapter(query);

                DataList1.DataSource = result;
                DataList1.DataBind();
            }
        }

        protected void ImageButton1_Command(object sender, CommandEventArgs e)
        {
            var pid = Convert.ToInt32(e.CommandArgument);
            Session["productid"] = pid;

            Response.Redirect("ViewOneProduct.aspx");
        }
    }
}