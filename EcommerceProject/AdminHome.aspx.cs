using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class AdminHome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["userid"] == null || string.IsNullOrEmpty(Session["userid"].ToString()))
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                btnAddCategory.ImageUrl = "~/Images/AddCategory.png";
                btnAddProduct.ImageUrl = "~/Images/AddProduct.jpeg";
                btnEditCategory.ImageUrl = "~/Images/EditCategory.jpeg";
                btnEditProduct.ImageUrl = "~/Images/EditProduct.jpeg";
            }
        }
    }
}