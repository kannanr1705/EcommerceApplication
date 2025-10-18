using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class UserFeedback : System.Web.UI.Page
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
                var query = "Select f.Feedback_ID,u.UserName,p.ProductName,f.ReviewMessage,f.Rating " +
                            "from Feedback f " +
                            "inner join Users u on u.User_ID = f.UserID " +
                            "inner join Product p on p.Product_ID = f.ProductID " +
                            "where f.FeedbackStatus = 1";
                var result = conn.fn_adaptertable(query);
                GridView1.DataSource = result;
                GridView1.DataBind();                
            }
        }

        protected void GridView1_SelectedIndexChanging(object sender, GridViewSelectEventArgs e)
        {
            var feedbackID = Convert.ToInt32(GridView1.DataKeys[e.NewSelectedIndex].Value);
            Session["feedbackid"] = feedbackID;
            Response.Redirect("FeedbackReply.aspx");
        }
    }
}