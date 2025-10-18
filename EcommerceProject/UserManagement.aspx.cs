using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class UserManagement : System.Web.UI.Page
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
                GridBind();
            }
        }
        public void GridBind()
        {
            var query = "select User_ID, UserName, Email, Phone,UserStatus from Users order by UserStatus asc";
            var result = conn.fn_adaptertable(query);

            GridView1.DataSource = result;
            GridView1.DataBind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            GridBind();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            GridBind();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            var i = e.RowIndex;
            var id = Convert.ToInt32(GridView1.DataKeys[i].Value);

            TextBox txtstatus = (TextBox)GridView1.Rows[i].Cells[4].Controls[0];

            string query = "update Users set UserStatus = '"+txtstatus.Text+"' where User_ID = " + id + " ";

            var n = conn.fun_nonquery(query);

            if (n == 1)
            {
                GridView1.EditIndex = -1;
                GridBind();
            }
        }

        protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            GridView1.PageIndex = e.NewPageIndex;
            GridBind();
        }
    }
}