using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MySql.Data.MySqlClient;
using System.Configuration;
using BCrypt.Net;

namespace PROJECT
{
    public partial class LOGIN : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

            using (MySqlConnection conn = new MySqlConnection(connStr))
            {
                conn.Open();

                string query = "SELECT rpass, role FROM reg WHERE remail=@Email"; MySqlCommand cmd = new MySqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);

                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    string storedHash = result.ToString();

                    if (BCrypt.Net.BCrypt.Verify(txtPassword.Text, storedHash))
                    {
                        Session["UserEmail"] = txtEmail.Text;
                        Response.Redirect("HOME.aspx");
                    }
                    else
                    {
                        lblMessage.Text = "Invalid password.";
                    }
                }
                else
                {
                    lblMessage.Text = "User not found.";
                }
            }

        }
    }
}