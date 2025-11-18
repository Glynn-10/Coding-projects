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
    public partial class Account_Details : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAccountDetails();
                LoadTransactions();
            }
        }

        private void LoadAccountDetails()
        {
            if (Request.QueryString["AccountID"] == null || Session["CustomerID"] == null)
            {
                Response.Redirect("Home Page.aspx");
            }
                

            int accountId = Convert.ToInt32(Request.QueryString["AccountID"]);
            string connectionString = WebConfigurationManager.ConnectionStrings["BillionBankDB"].ConnectionString;

            using (OleDbConnection conn = new OleDbConnection(connectionString))
            {
                string query = "SELECT AccountNumber, CreationDate, CurrentBalance FROM Accounts WHERE AccountID = @AccountID";
                OleDbCommand cmd = new OleDbCommand(query, conn);
                cmd.Parameters.AddWithValue("@AccountID", accountId);

                conn.Open();
                OleDbDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblAccountNumber.Text = "Account Number: " + reader["AccountNumber"].ToString();
                    lblCreationDate.Text = "Creation Date: " + Convert.ToDateTime(reader["CreationDate"]).ToString("dd/MM/yyyy");
                    lblCurrentBalance.Text = "Current Balance: R" + Convert.ToDecimal(reader["CurrentBalance"]).ToString("F2");
                }
            }
        }

        private void LoadTransactions()
        {
            int accountId = Convert.ToInt32(Request.QueryString["AccountID"]);
            string connectionString = WebConfigurationManager.ConnectionStrings["BillionBankDB"].ConnectionString;

            using (OleDbConnection conn = new OleDbConnection(connectionString))
            {
                string query = "SELECT TransactionDate, Amount, SourceAccountID, DestinationAccountID FROM Transactions " +
                               "WHERE SourceAccountID = @AccountID OR DestinationAccountID = @AccountID";
                OleDbCommand cmd = new OleDbCommand(query, conn);
                cmd.Parameters.AddWithValue("@AccountID", accountId);

                OleDbDataAdapter da = new OleDbDataAdapter(cmd);
                //DataTable dt = new DataTable();
                //da.Fill(dt);

                //gvTransactions.DataSource = dt;
                //gvTransactions.DataBind();
            }
        }


        protected void btnTransferMoney_Click(object sender, EventArgs e)
        {
            Response.Redirect("Transfer.aspx?AccountID=" + Request.QueryString["AccountID"]);
        }
    }
}