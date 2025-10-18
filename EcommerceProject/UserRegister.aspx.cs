using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class UserRegister : System.Web.UI.Page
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
                var query = "Select State_ID,StateName from [State]";
                var result = conn.fn_adapter(query);

                dropstate.DataSource = result;
                dropstate.DataTextField = "StateName";
                dropstate.DataValueField = "State_ID";
                dropstate.DataBind();

                dropstate.Items.Insert(0, new ListItem("-- Select State --", "0"));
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

        protected void dropstate_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (dropstate.SelectedItem.Value != "0")
            {
                var id = dropstate.SelectedItem.Value;

                var query = "Select District_ID,DistrictName from [District] where StateID  = " + id + "";

                var result = conn.fn_adapter(query);

                dropdistrict.DataSource = result;
                dropdistrict.DataTextField = "DistrictName";
                dropdistrict.DataValueField = "District_ID";
                dropdistrict.DataBind();

                dropdistrict.Items.Insert(0, new ListItem("-- Select District --", "0"));
            }
            else
            {
                dropdistrict.Items.Clear();
                dropdistrict.Items.Insert(0, new ListItem("-- Select District --", "0"));
            }
        }

        protected void btnregister_Click(object sender, EventArgs e)
        {
            var usercheck = "select Count(Login_id) from LoginDetails where username = '" + txtusername.Text + "'";
            var i = conn.fun_scalar(usercheck);

            if (Convert.ToInt32(i) > 0)
            {
                lblregister.Text = "User already exists";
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

                var stateid = dropstate.SelectedItem.Value;
                var districtid = dropdistrict.SelectedItem.Value;

                var admininsert = "Insert into Users values (" + regid + ",'" + txtname.Text + "' ,"+txtage.Text+",'" + txtemail.Text + "','" + txtphone.Text + "','"+txtaddress.Text+"','"+txtlocation.Text+"',"+txtpincode.Text+","+stateid+","+districtid+",'Active')";
                var n = conn.fun_nonquery(admininsert);

                if (n == 1)
                {
                    var logininsert = "insert into loginDetails values (" + regid + ",'" + txtusername.Text + "','" + txtpassword.Text + "','User')";

                    var m = conn.fun_nonquery(logininsert);

                    if (m == 1)
                    {
                        lblregister.Text = "User Registered Successfully";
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
                    lblregister.Text = "Unable to register User";
                    lblregister.Visible = true;
                }

            }
        }
    }
}