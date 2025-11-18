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
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {   
            {

                string email = txtEmail.Text;
                string password = txtPassword.Text;

                string connectionString = WebConfigurationManager.ConnectionStrings["BillionBankDB"].ConnectionString;

                using (OleDbConnection conn = new OleDbConnection(connectionString))
                {
                    string query = "SELECT CustomerID FROM Customers WHERE EmailAddress = @Email AND Password = @Password";
                    OleDbCommand cmd = new OleDbCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Password", password);

                    conn.Open();
                    object result = cmd.ExecuteScalar();

                    if (result != null)
                    {
                        Session["CustomerID"] = result;
                        Response.Redirect("AccountOverview.aspx");
                    }
                    else
                    {
                        //lblMessage.Text = "Invalid email or password.";
                    }
                }
            }
        }
        protected void btnLoginIn_Click(object sender, EventArgs e)
            {
                btnLoginIn.Text = "Success";

                Response.Redirect("Home Page.aspx");
            }

        protected void btnRecoverPassword_Click(object sender, EventArgs e)
            {
                Response.Redirect("PasswordRecovery.aspx");
            }
        

        //protected void btnRecoverPassword_Click(object sender, EventArgs e)
        //{

        //}

        }
    }