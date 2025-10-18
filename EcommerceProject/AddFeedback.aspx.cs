using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class AddFeedback : System.Web.UI.Page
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
                var productquery = "Select o.ProductID,p.ProductName " +
                                     "from Orders o " +
                                     "inner join Product p on p.Product_ID = o.ProductID " +
                                     "inner join Users u on u.User_ID = o.UserID " +
                                     "left join Feedback f  on f.UserID = u.User_ID " +
                                     "and f.ProductID = p.Product_ID " +
                                     "Where u.User_ID = "+Session["userid"]+" and OrderStatus = 'paid' " +
                                     "and f.Feedback_ID is null";
                var result = conn.fn_adaptertable(productquery);

                if(result.Rows.Count >0)
                {
                    Panel1.Visible = true;
                    lblProductstoReview.Visible = false;
                    DropDownList1.DataSource = result;
                    DropDownList1.DataValueField = "ProductID";
                    DropDownList1.DataTextField = "ProductName";
                    DropDownList1.DataBind();
                }
                else
                {
                    Panel1.Visible = false;
                    lblProductstoReview.Visible = true;
                    lblProductstoReview.Text = "No Product to Review";
                }
                
            }                        
        }

        protected void btnAddReview_Click(object sender, EventArgs e)
        {
            var checkfeedback = "Select count(feedback_id) from feedback where userid = " + Session["userid"] + " and productid  = " + DropDownList1.SelectedItem.Value + " and FeedbackStatus = 1";

            var i = conn.fun_scalar(checkfeedback);
            if (i == "1")
            {
                lblReview.Text = "Feedback already added";
                lblReview.Visible = true;
            }
            else
            {
                var insertquery = "insert into feedback values(" + DropDownList1.SelectedItem.Value + "," + Session["userid"] + ",'" + txtReview.Text + "'," + txtRating.Text + ",'',1)";
                var n = conn.fun_nonquery(insertquery);
                if (n == 1)
                {
                    lblReview.Text = "Feedback added";
                    lblReview.Visible = true;
                }
                else
                {
                    lblReview.Text = "Feedback cannot be added";
                    lblReview.Visible = true;
                }
            }
        }
    }
}