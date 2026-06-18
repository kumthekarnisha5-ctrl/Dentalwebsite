using MySql.Data.MySqlClient;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PROJECT
{
    public partial class CONTACT : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string subject = ddlSubject.SelectedValue;
            string message = txtMessage.Text.Trim();

            // Simple validation
            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(message))
            {
                Response.Write("<script>alert('Please fill all required fields.');</script>");
                return;
            }

            // Get MySQL connection string from Web.config
            string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

            using (MySqlConnection con = new MySqlConnection(connStr))
            {
                string query = @"INSERT INTO con (cname, cemail, phone, subject, message) 
                                 VALUES (@Name, @Email, @Phone, @Subject, @Message)";

                using (MySqlCommand cmd = new MySqlCommand(query, con))
                {
                    // Add parameters to prevent SQL Injection
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Phone", phone);
                    cmd.Parameters.AddWithValue("@Subject", subject);
                    cmd.Parameters.AddWithValue("@Message", message);

                    try
                    {
                        con.Open();
                        cmd.ExecuteNonQuery();
                        Response.Write("<script>alert('Your message has been sent successfully!');</script>");

                        // Clear form
                        txtName.Text = "";
                        txtEmail.Text = "";
                        txtPhone.Text = "";
                        ddlSubject.SelectedIndex = 0;
                        txtMessage.Text = "";
                    }
                    catch (Exception ex)
                    {
                        Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
                    }
                }
            }
        }
    }
}