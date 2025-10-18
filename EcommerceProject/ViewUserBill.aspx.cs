using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class ViewUserBill : System.Web.UI.Page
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
                List<int> orderIDs = Session["orderIDs"] as List<int>;
                var orderId = string.Join(",", orderIDs);

                var query = "select * from Users where user_id  = "+Session["userid"]+"";
                var reader = conn.fun_reader(query);

                while(reader.Read())
                {
                    lblname.Text = reader["UserName"].ToString();
                    lblphone.Text = reader["Phone"].ToString();
                    lblemail.Text = reader["Email"].ToString();
                    lbldate.Text = DateTime.Now.ToShortDateString();
                }

                var orderquery = "Select * from Orders o " +
                    "inner join product p on p.product_ID = o.productid where o.Order_id  in ("+orderId+")" +
                    "and orderstatus = 'order' ";
                var result = conn.fn_adaptertable(orderquery);

                var totalquery = "select sum(subtotal) from orders where userid  = " + Session["userid"] + " and order_id in (" + orderId + ")";
                var grandtotal = Convert.ToDecimal(conn.fun_scalar(totalquery));

                GridView1.DataSource = result;
                GridView1.DataBind();

                GridView1.FooterRow.Cells[2].Text = "Grand Total";
                GridView1.FooterRow.Cells[3].Text = grandtotal.ToString("C2", new System.Globalization.CultureInfo("hi-IN"));
                GridView1.FooterRow.Font.Bold = true;
            }
        }

        protected void btnProceedPay_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddBankAccount.aspx");
        }
    }
}