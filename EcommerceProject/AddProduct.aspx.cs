using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class AddProduct : System.Web.UI.Page
    {
        DBConnection conn = new DBConnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["userid"] == null || string.IsNullOrEmpty(Session["userid"].ToString()))
            {
                Response.Redirect("Login.aspx");
            }
            if(!IsPostBack)
            {
                var query = "Select Category_ID , CategoryName from Category where CategoryStatus  = 'Available'";
                var categories = conn.fn_adapter(query);

                dropCategory.DataSource = categories;
                dropCategory.DataTextField = "CategoryName";
                dropCategory.DataValueField = "Category_ID";
                dropCategory.DataBind();

                dropCategory.Items.Insert(0, new ListItem("-- Select Category --", "0"));

            }
        }

        protected void btnAddProduct_Click(object sender, EventArgs e)
        {
            var productexis = "select count(Product_ID) from product where  categoryid  = "+dropCategory.SelectedItem.Value+" and ProductName = '"+txtname.Text+"'";
            var i = conn.fun_scalar(productexis);

            if(Convert.ToInt32(i) == 1)
            {
                lbladdproduct.Text = "Product Exists";
                lbladdproduct.Visible = true;
            }
            else
            {
                var path = "~/Uploads/" + FileUpload1.FileName;
                FileUpload1.SaveAs(MapPath(path));

                var query = "Insert into Product values("+dropCategory.SelectedItem.Value+",'"+txtname.Text+"','"+path+"','"+txtdescription.Text+"',"+txtprice.Text+","+txtstock.Text+",'Available')";

                var n = conn.fun_nonquery(query);

                if (n ==1)
                {
                    lbladdproduct.Text = "Product Added Successfully";
                    lbladdproduct.Visible = true;
                }
                else
                {
                    lbladdproduct.Text = "Unable to add product";
                    lbladdproduct.Visible = true;
                }
            }
        }
    }
}