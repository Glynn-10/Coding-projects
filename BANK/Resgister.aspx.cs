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
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string email = txtEmail.Text;
            string password = txtPassword.Text;
            string fullName = txtName.Text;
            string idNumber = txtIdNumber.Text;
            string address = txtAddress.Text;
            string contactNumber = txtContactNumber.Text;
            string securityQuestion = txtSecurityQuestion.Text;
            string securityAnswer = txtSecurityAnswer.Text;


             string connectionString = WebConfigurationManager.ConnectionStrings["BillionBankDB"].ConnectionString;

            using (OleDbConnection conn = new OleDbConnection(connectionString))
            {
                string query = "INSERT INTO Customers (FullName, EmailAddress, Password, IDNumber, Address, ContactNumber, SecurityQuestion, SecurityAnswer) " +
                           "VALUES (@FullName, @EmailAddress, @Password, @IDNumber, @Address, @ContactNumber, @SecurityQuestion, @SecurityAnswer)";
                
                OleDbCommand cmd = new OleDbCommand(query, conn);
                cmd.Parameters.AddWithValue("@FullName", fullName);
                cmd.Parameters.AddWithValue("@EmailAddress", email);
                cmd.Parameters.AddWithValue("@Password", password);
                cmd.Parameters.AddWithValue("@IDNumber", idNumber);
                cmd.Parameters.AddWithValue("@Address", address);
                cmd.Parameters.AddWithValue("@ContactNumber", contactNumber);
                cmd.Parameters.AddWithValue("@SecurityQuestion", securityQuestion);
                cmd.Parameters.AddWithValue("@SecurityAnswer", securityAnswer);


                conn.Open();
                cmd.ExecuteNonQuery();

                cmd.CommandText = "SELECT @@Identity";
                int customerId = (int)cmd.ExecuteScalar();

                // Create default account with R100 deposit
                cmd.CommandText = "INSERT INTO Accounts (CustomerID, AccountNumber, CreationDate, CurrentBalance) " +
                                  "VALUES (@CustomerID, @AccountNumber, @CreationDate, @CurrentBalance)";
                cmd.Parameters.Clear();
                cmd.Parameters.AddWithValue("@CustomerID", customerId);
                cmd.Parameters.AddWithValue("@AccountNumber", Guid.NewGuid().ToString());
                cmd.Parameters.AddWithValue("@CreationDate", DateTime.Now);
                cmd.Parameters.AddWithValue("@CurrentBalance", 100.00);

                cmd.ExecuteNonQuery();

                //lblMessage.ForeColor = System.Drawing.Color.Green;
                //lblMessage.Text = "Registration successful! Please log in.";

            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            btnSubmit.Text = "Success";

            Response.Redirect("Home Page.aspx");
        }
    }
}