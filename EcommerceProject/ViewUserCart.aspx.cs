using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class ViewUserCart : System.Web.UI.Page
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
                BindGrid();
            }
        }

        public void BindGrid()
        {
            BtnConfirm.Enabled = false;
            var query = "Select c.ProductID,p.ProductName as Product, p.ProductPrice as Price, c.Quantity,c.SubTotal " +
                            " from Cart c" +
                            " inner join Product p" +
                            " on p.Product_ID = c.ProductID" +
                            " Where c.CartStatus = 1" +
                            " and c.UserID = " + Session["userid"] + "";
            var result = conn.fn_adaptertable(query);

            if(result.Rows.Count>0)
            {
                BtnConfirm.Enabled = true;
            }

            GridView1.DataSource = result;
            GridView1.DataBind();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            var i = e.RowIndex;
            var id = Convert.ToInt32(GridView1.DataKeys[i].Value);
            var query = "Delete from Cart where ProductID  = " + id + " and userid  = "+Session["userid"]+" and cartstatus = 1";
            var r = conn.fun_nonquery(query);

            if (r > 0)
            {
                lblcart.Text = "Row Deleted";
                lblcart.Visible = true;
            }

            BindGrid();         
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            var i = e.RowIndex;
            var id = Convert.ToInt32(GridView1.DataKeys[i].Value);

            TextBox txtquantity = (TextBox)GridView1.Rows[i].Cells[2].Controls[0];
            var quatity = Convert.ToInt32(txtquantity.Text);

            if (quatity < 1)
            {
                lblcart.Text = "Quantity cannot be less than 1";
                lblcart.Visible = true;
            }
            else
            {
                var pricequery = "Select p.ProductPrice as Price " +
                                " from Cart c" +
                                " inner join Product p" +
                                " on p.Product_ID = c.ProductID" +
                                " Where c.CartStatus = 1" +
                                " and c.UserID = " + Session["userid"] + "" +
                                " and c.ProductID = " + id + "";
                var price = conn.fun_scalar(pricequery);


                var subtotal = quatity * Convert.ToDecimal(price);


                var query = "Update Cart Set Quantity = " + quatity + ", Subtotal = " + subtotal + " " +
                            " where ProductID = " + id + "" +
                            " and UserID = " + Session["userid"] + "" +
                            " and CartStatus = 1";
                var u = conn.fun_nonquery(query);
                if (u > 0)
                {
                    lblcart.Text = "Quantity Updated";
                    lblcart.Visible = true;
                }

                GridView1.EditIndex = -1;
            }
            BindGrid();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            BindGrid();
        }

        protected void BtnConfirm_Click(object sender, EventArgs e)
        {
            var query = "Select c.ProductID " +
                                " from Cart c" +
                                " inner join Product p" +
                                " on p.Product_ID = c.ProductID" +
                                " Where c.CartStatus = 1" +
                                " and c.UserID = " + Session["userid"] + "";
            var reader = conn.fun_reader(query);
            List<int> productIDs = new List<int>();
            List<int> orderIDs = new List<int>();
            while (reader.Read())
            {
                productIDs.Add(Convert.ToInt32(reader["ProductID"]));
            }
            foreach(var productid in productIDs)
            {
                var price =0m ;
                var quantity = 0;
                var subtotal = 0m;

                var product = "select * from Cart where Productid  = "+productid+" and userid  = "+Session["userid"]+" and cartstatus = 1";
                var reader1 = conn.fun_reader(product);

                while(reader1.Read())
                {
                    quantity = Convert.ToInt32(reader1["Quantity"]);
                    subtotal = Convert.ToDecimal(reader1["SubTotal"]);
                }

                var order = "insert into Orders values("+productid+","+Session["userid"]+",'"+DateTime.Now.ToShortDateString()+"',"+quantity+","+subtotal+",'order')"+
                    "SELECT SCOPE_IDENTITY();";
                var orderID = Convert.ToInt32(conn.fun_scalar(order));

                orderIDs.Add(orderID);

                var updatestatus = "update cart set cartstatus = 0 where productid  = "+productid+" and userid  = "+Session["userid"]+" and cartstatus = 1";
                var s = conn.fun_nonquery(updatestatus);

                if(orderID > 0)
                {
                    lblcart.Text = "Order Added";
                    lblcart.Visible = true;
                }
            }

            Session["orderIDs"] = orderIDs;
            var orderId = string.Join(",", orderIDs);

            var totalquery = "select sum(subtotal) from orders where userid  = "+Session["userid"]+" and order_id in ("+orderId+")";
            var grandtotal = Convert.ToDecimal(conn.fun_scalar(totalquery));

            var billing = "insert into Bill values("+Session["userid"]+","+grandtotal+",'"+DateTime.Now.ToShortDateString()+"')";
            var b = conn.fun_nonquery(billing);

            Response.Redirect("ViewUserBill.aspx");

            
        }
    }
}