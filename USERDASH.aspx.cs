using MySql.Data.MySqlClient;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PROJECT
{
    public partial class USERDASH : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null || Session["Role"] == null || Session["Role"].ToString() != "user")
            {
                Response.Redirect("LOGIN.aspx");
            }
            if (!IsPostBack)
            {
                LoadMyAppointments();
            }
        }

        // SHOW BOOK APPOINTMENT PANEL
        protected void btnBook_Click(object sender, EventArgs e)
        {
            pnlBook.Visible = true;
            pnlAppointments.Visible = false;
        }

        // SHOW MY APPOINTMENTS PANEL
        protected void btnMyAppointments_Click(object sender, EventArgs e)
        {
            pnlBook.Visible = false;
            pnlAppointments.Visible = true;

            LoadMyAppointments();
        }

        private void LoadMyAppointments()
        {
            string email = Session["UserEmail"].ToString();

            using (MySqlConnection conn = new MySqlConnection(connStr))
            {
                conn.Open();

                string query = "SELECT * FROM appointments WHERE patient_email=@email";

                MySqlCommand cmd = new MySqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@email", email);

                MySqlDataAdapter da = new MySqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvMyAppointments.DataSource = dt;
                gvMyAppointments.DataBind();
            }
        }

        protected void gvMyAppointments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "CancelAppointment")
            {
                int id = Convert.ToInt32(e.CommandArgument);

                using (MySqlConnection conn = new MySqlConnection(connStr))
                {
                    conn.Open();

                    string email = Session["UserEmail"].ToString();

                    string query = "UPDATE appointments SET status = 'Cancelled'WHERE id = @id AND patient_email = @email";
                    MySqlCommand cmd = new MySqlCommand(query, conn);

                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.Parameters.AddWithValue("@email", email);
                    cmd.ExecuteNonQuery();
                }

                LoadMyAppointments();
            }
        }

        // BOOK APPOINTMENT
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string email = Session["UserEmail"].ToString();

            using (MySqlConnection conn = new MySqlConnection(connStr))
            {
                conn.Open();

                string getName = "SELECT rname FROM reg WHERE remail=@email";
                MySqlCommand nameCmd = new MySqlCommand(getName, conn);
                nameCmd.Parameters.AddWithValue("@email", email);

                string name = nameCmd.ExecuteScalar().ToString();

                string query = "INSERT INTO appointments(patient_name,patient_email,appointment_date,appointment_time,status) VALUES(@name,@email,@date,@time,'Booked')";

                MySqlCommand cmd = new MySqlCommand(query, conn);

                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Parameters.AddWithValue("@date", txtDate.Text);
                cmd.Parameters.AddWithValue("@time", txtTime.Text);

                cmd.ExecuteNonQuery();
            }

            LoadMyAppointments();
        }

        // LOGOUT
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("LOGIN.aspx");
        }
    }
}