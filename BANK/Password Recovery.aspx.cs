using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.OleDb;
using System.Web.Configuration;


namespace BANK
{
    public partial class Password_Recovery : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text;
            string connectionString = WebConfigurationManager.ConnectionStrings["BillionBankDB"].ConnectionString;

            using (OleDbConnection conn = new OleDbConnection(connectionString))
            {
                string query = "SELECT SecurityQuestion FROM Customers WHERE EmailAddress = @Email";
                OleDbCommand cmd = new OleDbCommand(query, conn);
                cmd.Parameters.AddWithValue("@Email", email);

                conn.Open();
                OleDbDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    string securityQuestion = reader["SecurityQuestion"].ToString();
                    Response.Redirect("SecurityQuestion.aspx?Email=" + email + "&Question=" + Server.UrlEncode(securityQuestion));
                }
                else
                {
                    //lblMessage.Text = "Email not found.";
                }
            }
        }

        //protected void Button1_Click(object sender, EventArgs e)
        //{

        //}
    }
}