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
    public partial class Home_Page : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAccounts();
            }
        }

        private void LoadAccounts()
        {
            if (Session["CustomerID"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            int customerId = (int)Session["CustomerID"];
            string connectionString = WebConfigurationManager.ConnectionStrings["BillionBankDB"].ConnectionString;

            using (OleDbConnection conn = new OleDbConnection(connectionString))
            {
                string query = "SELECT AccountID, AccountNumber, CreationDate, CurrentBalance FROM Accounts WHERE CustomerID = @CustomerID";
                OleDbCommand cmd = new OleDbCommand(query, conn);
                cmd.Parameters.AddWithValue("@CustomerID", customerId);

               
            }
        }

        protected void btnLogOut_Click(object sender, EventArgs e)
        {
            Response.Redirect("WebForm1.aspx");
        }

        protected void btnNewAccount_Click(object sender, EventArgs e)
        {
            if (Session["CustomerID"] != null)
            {
                int customerId = (int)Session["CustomerID"];
                string connectionString = WebConfigurationManager.ConnectionStrings["BillionBankDB"].ConnectionString;

                using (OleDbConnection conn = new OleDbConnection(connectionString))
                {
                    string query = "INSERT INTO Accounts (CustomerID, AccountNumber, CreationDate, CurrentBalance) " +
                                   "VALUES (@CustomerID, @AccountNumber, @CreationDate, @CurrentBalance)";
                    OleDbCommand cmd = new OleDbCommand(query, conn);
                    cmd.Parameters.AddWithValue("@CustomerID", customerId);
                    cmd.Parameters.AddWithValue("@AccountNumber", Guid.NewGuid().ToString());
                    cmd.Parameters.AddWithValue("@CreationDate", DateTime.Now);
                    cmd.Parameters.AddWithValue("@CurrentBalance", 0.00);

                    conn.Open();
                    cmd.ExecuteNonQuery();

                    //lblMessage.ForeColor = System.Drawing.Color.Green;
                    //lblMessage.Text = "New account created successfully.";
                    //LoadAccounts();
                }
            }
    }

        protected void btnTransfer_AccountDetails_Click(object sender, EventArgs e)
        {
            Response.Redirect("Transfers.aspx");
        }

        //protected void btnLogOut_Click(object sender, EventArgs e)
        //{
        //    Response.Redirect("WebForm1.aspx");
        //}

        //protected void btnNewAccount_Click(object sender, EventArgs e)
        //    {

        //    }

        //protected void btnTransfer_Click(object sender, EventArgs e)
        //{
        //    Response.Redirect("Transfers.aspx");
        //}
    }
}