using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class AddBankAccount : System.Web.UI.Page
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
                var userquery = "Select UserName from users where User_ID = " + Session["userid"] + "";
                var username = conn.fun_scalar(userquery);

                lblAccountOwner.Text = username;

            }
        }

        protected void btnAddBank_Click(object sender, EventArgs e)
        {
            var accNum = txtAccNumber.Text;
            var accQuery = "Select Count(Account_id) from Account where AccountNumber = '" + txtAccNumber.Text + "' and userid = "+Session["userid"]+"";
            var accExists = conn.fun_scalar(accQuery);
            if(accExists =="1")
            {
                lblAddAccount.Text = "Account Already exists";
                lblAddAccount.Visible = true;

                Session["accountnumber"] = txtAccNumber.Text;
                btnPayment.Enabled = true;
            }
            else
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandText = "Sp_AddBankAccount";

                cmd.Parameters.AddWithValue("@UserID", Session["userid"]);
                cmd.Parameters.AddWithValue("@AccountNumber", txtAccNumber.Text);
                cmd.Parameters.AddWithValue("@AccountType", txtAccType.Text);
                cmd.Parameters.AddWithValue("@Balance", txtbalance.Text);


                SqlParameter sp = new SqlParameter();
                sp.DbType = DbType.Int32;
                sp.ParameterName = "@status";
                sp.Direction = ParameterDirection.Output;
                cmd.Parameters.Add(sp);

                conn.fun_SPnonquery(cmd);
                int outputval = Convert.ToInt32(sp.Value);
                if (outputval == 1)
                {
                    lblAddAccount.Text = "Inserted";
                    lblAddAccount.Visible = true;
                    btnPayment.Enabled = true;

                    Session["accountnumber"] = txtAccNumber.Text;
                }
            }
        }

        protected void btnPayment_Click(object sender, EventArgs e)
        {
            PaymentService.ServiceClient p = new PaymentService.ServiceClient();
            var balance = p.AcctBalanceCheck(Session["accountnumber"].ToString(), Convert.ToInt32(Session["userid"]));

            List<int> orderIDs = Session["orderIDs"] as List<int>;
            var orderId = string.Join(",", orderIDs);

            var totalquery = "select sum(subtotal) from orders where userid  = " + Session["userid"] + " and order_id in (" + orderId + ")";
            var grandtotal = Convert.ToDecimal(conn.fun_scalar(totalquery));

            if (grandtotal > Convert.ToDecimal(balance))
            {
                string script = "alert('Insufficient Balance');";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
            }
            else
            {
                var payment = p.completePayment(Convert.ToInt32(Session["userid"]), Session["accountnumber"].ToString(), grandtotal, orderIDs.ToArray());

                if(payment == "1")
                {
                    string script = "alert('Payment Successful'); window.location='UserHome.aspx';";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);

                }
                else
                {
                    string script = "alert('Payment cannot be completed');";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
                }
            }

        }
    }
}