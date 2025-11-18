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
    public partial class Transfers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //protected void Page_Load(object sender, EventArgs e)
            {
                if (!IsPostBack)
                {
                    LoadSourceAccount();
                }
            }
        }
        private void LoadSourceAccount()
        {
            if (Request.QueryString["AccountID"] == null || Session["CustomerID"] == null)
            {
                Response.Redirect("AccountOverview.aspx");
            }

            int accountId = Convert.ToInt32(Request.QueryString["AccountID"]);
            string connectionString = WebConfigurationManager.ConnectionStrings["BillionBankDB"].ConnectionString;

            using (OleDbConnection conn = new OleDbConnection(connectionString))
            {
                string query = "SELECT AccountNumber, CurrentBalance FROM Accounts WHERE AccountID = @AccountID";
                OleDbCommand cmd = new OleDbCommand(query, conn);
                cmd.Parameters.AddWithValue("@AccountID", accountId);

                conn.Open();
                OleDbDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblSourceAccount.Text = "Source Account: " + reader["AccountNumber"].ToString();
                }
            }
        }


        protected void btnTranfer_Click(object sender, EventArgs e)
        {
            {
                if (Request.QueryString["AccountID"] == null || Session["CustomerID"] == null)
                {
                    Response.Redirect("AccountOverview.aspx");
                }

                int sourceAccountId = Convert.ToInt32(Request.QueryString["AccountID"]);
                string destinationAccountNumber = txtDestinationAccount.Text;
                decimal amount = Convert.ToDecimal(txtAmount.Text);

                string connectionString = WebConfigurationManager.ConnectionStrings["BillionBankDB"].ConnectionString;

                using (OleDbConnection conn = new OleDbConnection(connectionString))
                {
                    conn.Open();

                    // The account where the money will be transferred to
                    string query = "SELECT AccountID, CurrentBalance FROM Accounts WHERE AccountNumber = @AccountNumber";
                    OleDbCommand cmd = new OleDbCommand(query, conn);
                    cmd.Parameters.AddWithValue("@AccountNumber", destinationAccountNumber);

                    OleDbDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        int destinationAccountId = Convert.ToInt32(reader["AccountID"]);
                        decimal destinationBalance = Convert.ToDecimal(reader["CurrentBalance"]);

                        // Balance of customers account
                        query = "SELECT CurrentBalance FROM Accounts WHERE AccountID = @AccountID";
                        cmd = new OleDbCommand(query, conn);
                        cmd.Parameters.AddWithValue("@AccountID", sourceAccountId);

                        decimal sourceBalance = Convert.ToDecimal(cmd.ExecuteScalar());

                        if (sourceBalance >= amount)
                        {
                            // Update source account balance
                            query = "UPDATE Accounts SET CurrentBalance = @NewBalance WHERE AccountID = @AccountID";
                            cmd = new OleDbCommand(query, conn);
                            cmd.Parameters.AddWithValue("@NewBalance", sourceBalance - amount);
                            cmd.Parameters.AddWithValue("@AccountID", sourceAccountId);
                            cmd.ExecuteNonQuery();

                            // Update destination account balance
                            query = "UPDATE Accounts SET CurrentBalance = @NewBalance WHERE AccountID = @AccountID";
                            cmd = new OleDbCommand(query, conn);
                            cmd.Parameters.AddWithValue("@NewBalance", destinationBalance + amount);
                            cmd.Parameters.AddWithValue("@AccountID", destinationAccountId);
                            cmd.ExecuteNonQuery();

                            // Insert transaction record
                            query = "INSERT INTO Transactions (SourceAccountID, DestinationAccountID, Amount, TransactionDate) " +
                                    "VALUES (@SourceAccountID, @DestinationAccountID, @Amount, @TransactionDate)";
                            cmd = new OleDbCommand(query, conn);
                            cmd.Parameters.AddWithValue("@SourceAccountID", sourceAccountId);
                            cmd.Parameters.AddWithValue("@DestinationAccountID", destinationAccountId);
                            cmd.Parameters.AddWithValue("@Amount", amount);
                            cmd.Parameters.AddWithValue("@TransactionDate", DateTime.Now);
                            cmd.ExecuteNonQuery();


                        }
                    }
                }
            }
        }
    }
}

                    //        lblMessage.ForeColor = System.Drawing.Color.Green;
                    //        lblMessage.Text = "Transfer successful.";
                    //    }
                    //    else
                    //    {
                    //        lblMessage.Text = "Insufficient funds.";
                    //    }
                    //}
                    //else
                    //{
                    //    lblMessage.Text = "Invalid destination account.";
                    //}
                
                        
                    