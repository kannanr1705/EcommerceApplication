using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class AdminRegister : System.Web.UI.Page
    {
        DBConnection conn = new DBConnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["userid"] == null || string.IsNullOrEmpty(Session["userid"].ToString()))
            {
                Response.Redirect("Login.aspx");
            }
        }

        protected void txtusername_TextChanged(object sender, EventArgs e)
        {
            var usercheck = "select Count(Login_id) from LoginDetails where username = '" + txtusername.Text + "'";
            var i = conn.fun_scalar(usercheck);

            if (Convert.ToInt32(i) > 0)
            {
                lblregister.Text = "UserName is already in use";
                lblregister.Visible = true;
            }
        }

        protected void btnregister_Click(object sender, EventArgs e)
        {
            var usercheck = "select Count(Login_id) from LoginDetails where username = '" + txtusername.Text + "'";
            var i = conn.fun_scalar(usercheck);

            if (Convert.ToInt32(i) > 0)
            {
                lblregister.Text = "Admin already exists";
                lblregister.Visible = true;
            }
            else
            {
                var regid = 1;

                var maxidquery = "Select max(RegID) from LoginDetails";
                var maxid = conn.fun_scalar(maxidquery);

                if (maxid == "")
                {
                    regid = 1;
                }
                else
                {
                    regid = Convert.ToInt32(maxid) + 1;
                }

                var admininsert = "Insert into Admins values (" + regid + ",'"+txtname.Text+"' ,'" + txtemail.Text + "','" + txtphone.Text + "')";
                var n = conn.fun_nonquery(admininsert);

                if (n == 1)
                {
                    var logininsert = "insert into loginDetails values (" + regid + ",'" + txtusername.Text + "','" + txtpassword.Text + "','Admin')";

                    var m = conn.fun_nonquery(logininsert);

                    if (m == 1)
                    {
                        lblregister.Text = "Admin Registered Successfully";
                        lblregister.Visible = true;
                    }
                    else
                    {
                        lblregister.Text = "Invalid Entry";
                        lblregister.Visible = true;
                    }
                }
                else
                {
                    lblregister.Text = "Unable to register Admin";
                    lblregister.Visible = true;
                }

            }
        }
    }
}