using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MySql.Data.MySqlClient;
using System.Configuration;

namespace PROJECT
{
    public partial class MyAppointments : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadAppointments();
            }
        }
        private void LoadAppointments()
        {
            string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

            using (MySqlConnection con = new MySqlConnection(connStr))
            {
                con.Open();

                string query = @"SELECT id, appointment_date, appointment_time, 
                                 doctor_name, status 
                                 FROM appointments 
                                 WHERE patient_email=@Email";

                MySqlCommand cmd = new MySqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", Session["UserEmail"]);

                MySqlDataReader dr = cmd.ExecuteReader();

                gvAppointments.DataSource = dr;
                gvAppointments.DataBind();
            }
        }

        protected void gvAppointments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "CancelAppointment")
            {
                int rowIndex = Convert.ToInt32(e.CommandArgument);
                int appointmentId = Convert.ToInt32(gvAppointments.DataKeys[rowIndex].Value);

                GridViewRow row = gvAppointments.Rows[rowIndex];

                // Get date and time from grid
                DateTime appointmentDateTime = Convert.ToDateTime(
                    row.Cells[1].Text + " " + row.Cells[2].Text);

                double hoursLeft = (appointmentDateTime - DateTime.Now).TotalHours;

                if (hoursLeft >= 1)
                {
                    CancelAppointment(appointmentId);

                    // Reload grid
                    LoadAppointments();

                    // Auto refresh page
                    Response.Redirect(Request.RawUrl);
                }
                else
                {
                    Response.Write("<script>alert('You can cancel only 1 hour before appointment time.');</script>");
                }
            }
        }

        private void CancelAppointment(int id)
        {
            string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

            using (MySqlConnection con = new MySqlConnection(connStr))
            {
                con.Open();

                string query = "UPDATE appointments SET status='Cancelled' WHERE id=@Id";

                MySqlCommand cmd = new MySqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Id", id);
                cmd.ExecuteNonQuery();
            }
        }
    }
}