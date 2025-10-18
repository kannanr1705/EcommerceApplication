using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class AddCategory : System.Web.UI.Page
    {
        DBConnection conn = new DBConnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["userid"] == null || string.IsNullOrEmpty(Session["userid"].ToString()))
            {
                Response.Redirect("Login.aspx");
            }
        }

        protected void btnAddcategory_Click(object sender, EventArgs e)
        {
            var categoryexists = "select count(category_id) from category where CategoryName  = '"+txtname.Text+"'";
            var n = conn.fun_scalar(categoryexists);

            if (Convert.ToInt32(n) == 1)
            {
                lbladdcategory.Text = "Category already exists";
                lbladdcategory.Visible = true;
            }
            else {

                var path = "~/Uploads/" + FileUpload1.FileName;
                FileUpload1.SaveAs(MapPath(path));

                var insertquery = "Insert into category values('" + txtname.Text + "','" + path + "','Available','" + txtdescription.Text + "')";
                var i = conn.fun_nonquery(insertquery);

                if (i == 1)
                {
                    lbladdcategory.Text = "Category Added Successfully";
                    lbladdcategory.Visible = true;
                }
                else
                {
                    lbladdcategory.Text = "Unable to add Category";
                    lbladdcategory.Visible = true;
                }
            }
        }
    }
}