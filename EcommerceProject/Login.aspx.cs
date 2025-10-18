using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class Login : System.Web.UI.Page
    {
        DBConnection conn = new DBConnection();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnlogin_Click(object sender, EventArgs e)
        {
            var usercheck = "select count(regid) from logindetails where username ='"+txtusername.Text+"' and password  = '"+txtpassword.Text+"' ";

            var i = conn.fun_scalar(usercheck);

            if(Convert.ToInt32(i) == 1)
            {
                var userquery = "select regid from logindetails where username  ='" + txtusername.Text + "' and password = '" + txtpassword.Text + "'";
                var id = Convert.ToInt32(conn.fun_scalar(userquery));
                Session["userid"] = id;

                var logintype = "select usertype from logindetails where username  ='" + txtusername.Text + "' and password = '" + txtpassword.Text + "'";

                var type = conn.fun_scalar(logintype);

                if (type == "Admin")
                {
                    Session["Usertype"] = "Admin";
                    Response.Redirect("AdminHome.aspx");
                }
                else
                {
                    var activequery = "select count(user_id) from users where user_id = "+id+" and userstatus = 'active'";
                    var isactive = conn.fun_scalar(activequery);
                    if (isactive == "1")
                    {
                        Session["usertype"] = "User";
                        Response.Redirect("UserHome.aspx");
                    }
                    else
                    {
                        lbllogin.Text = "No active Accounts found";
                        lbllogin.Visible = true;
                    }
                }
            }
            else
            {
                lbllogin.Text = "No Accounts found";
                lbllogin.Visible = true;
            }
        }
    }
}