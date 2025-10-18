using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Mail;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceProject
{
    public partial class FeedbackReply : System.Web.UI.Page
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
                var query = "Select u.UserName,u.Email as UserMail, f.ReviewMessage, a.AdminName,a.Email as AdminMail " +
                            "from Feedback f " +
                            "inner join Users u on u.User_ID = f.UserID " +
                            "inner join Admins a on a.Admin_ID = " + Session["userid"] + " " +
                            "where f.Feedback_ID = " + Session["feedbackid"] + "";
                var reader = conn.fun_reader(query);
                while (reader.Read())
                {
                    lblAdmin.Text = reader["AdminName"].ToString();
                    lblAdminEmail.Text = reader["AdminMail"].ToString();
                    lbluser.Text = reader["UserName"].ToString();
                    lblUserEmail.Text = reader["UserMail"].ToString();
                    txtSubject.Text = "Thank You for Sharing your Feedback";
                    txtfeedback.Text = reader["ReviewMessage"].ToString();
                }


            }
        }

        protected void btnSendMail_Click(object sender, EventArgs e)
        {
            SendEmail2(lblAdmin.Text,lblAdminEmail.Text, "auzx chip eedi avyw", lbluser.Text,lblUserEmail.Text,txtSubject.Text,txtreply.Text);

            var query = "update Feedback set FeedbackStatus  = 0 where Feedback_ID = "+Session["feedbackid"]+"";
            var i = conn.fun_nonquery(query);
            
            if(i == 1)
            {
                lblreply.Text = "Reply mail send successfully";
                lblreply.Visible = true;
            }
        }

        public static void SendEmail2(string yourName, string yourGmailUserName, string yourGmailPassword, string toName, string toEmail, string subject, string body)

        {
            string to = toEmail; //To address    
            string from = yourGmailUserName; //From address    
            MailMessage message = new MailMessage(from, to);

            string mailbody = body;
            message.Subject = subject;
            message.Body = mailbody;
            message.BodyEncoding = Encoding.UTF8;
            message.IsBodyHtml = true;
            SmtpClient client = new SmtpClient("smtp.gmail.com", 587); //Gmail smtp    
            System.Net.NetworkCredential basicCredential1 = new
            System.Net.NetworkCredential(yourGmailUserName, yourGmailPassword);
            client.EnableSsl = true;
            client.UseDefaultCredentials = true;
            client.Credentials = basicCredential1;
            try
            {
                client.Send(message);
            }

            catch (Exception ex)
            {
                throw ex;
            }
        }
    }
}