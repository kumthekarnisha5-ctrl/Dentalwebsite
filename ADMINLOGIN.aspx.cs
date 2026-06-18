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
    public partial class ADMINLOGIN : System.Web.UI.Page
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

                string query = "SELECT rpass FROM reg WHERE remail=@Email AND role='admin'";
                MySqlCommand cmd = new MySqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());

                MySqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    string storedHash = reader["rpass"].ToString();

                    if (BCrypt.Net.BCrypt.Verify(txtPassword.Text, storedHash))
                    {
                        Session["Role"] = "admin";

                        Response.Redirect("~/ADMINDASH.aspx");
                    }
                    else
                    {
                        lblMessage.Text = "Invalid Password!";
                    }
                }
                else
                {
                    lblMessage.Text = "Admin not found!";
                }
            }
        }
    }
}
