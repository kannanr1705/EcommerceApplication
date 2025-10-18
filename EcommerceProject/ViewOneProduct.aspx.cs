using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class ViewOneProduct : System.Web.UI.Page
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
                var query = "Select * from Product p " +
                    "inner join category c on c.category_id = p.categoryid " +
                    " where Product_ID  = "+Session["productid"]+"";
                var reader = conn.fun_reader(query);

                while(reader.Read())
                {
                    lblname.Text = reader["ProductName"].ToString();
                    lblcategory.Text = reader["categoryName"].ToString();
                    lbldescription.Text = reader["ProductDescription"].ToString();
                    decimal price = Convert.ToDecimal(reader["ProductPrice"]);
                    lblprice.Text = string.Format("₹{0:N2}", price);
                    prodimage.ImageUrl = reader["ProductImage"].ToString();
                }
            }
        }

        protected void txtstock_TextChanged(object sender, EventArgs e)
        {
            lblstkavilable.Visible = false;

            var query = "Select ProductStock from product where  Product_ID  = " + Session["productid"] + "";
            var stock = conn.fun_scalar(query);

            if(Convert.ToInt32(txtquantity.Text) < 1)
            {
                lblstkavilable.Text = "Quantity cannot be less than 1";
                lblstkavilable.Visible = true;
            }
            else if(Convert.ToInt32(txtquantity.Text) > Convert.ToInt32(stock))
            {
                lblstkavilable.Text = "Maximum available stock is "+stock+"";
                lblstkavilable.Visible = true;
            }
        }

        protected void BtnContinue_Click(object sender, EventArgs e)
        {
            Response.Redirect("userHome.aspx");
        }

        protected void BtnAddCart_Click(object sender, EventArgs e)
        {
            var stocklimit = "Select ProductStock from product where  Product_ID  = " + Session["productid"] + "";
            var stock = conn.fun_scalar(stocklimit);

            if (Convert.ToInt32(txtquantity.Text) > Convert.ToInt32(stock))
            {
                lblstkavilable.Text = "Maximum available stock is " + stock + "";
                lblstkavilable.Visible = true;
            }
            else
            {
                decimal price = decimal.Parse(lblprice.Text,
                                NumberStyles.Currency,
                                new CultureInfo("en-IN"));
                var total = price * Convert.ToInt32(txtquantity.Text);

                var query = "insert into cart values("+Session["userid"]+","+Session["productid"]+","+txtquantity.Text+","+total+",'"+DateTime.Now+"',1)";
                var i = conn.fun_nonquery(query);

                if(i==1)
                {
                    txtquantity.Text = "";
                    lblcart.Text = "Product added to Cart";
                    lblcart.Visible = true;
                }
            }           
        }

        protected void BtnToCart_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewUserCart.aspx");
        }
    }
}