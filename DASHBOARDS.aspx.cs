using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using MySql.Data.MySqlClient;

namespace PROJECT
{
    public partial class DASHBOARDS : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("LOGIN.aspx");
            }

            if (!IsPostBack)
            {
                LoadAppointments();
            }
        }

        void LoadAppointments()
        {
            using (MySqlConnection conn = new MySqlConnection(connStr))
            {
                conn.Open();

                string query = @"SELECT id,
                                 service_name,
                                 appointment_date,
                                 appointment_time,
                                 doctor_name,
                                 status
                                 FROM appointments
                                 WHERE patient_email=@email
                                 ORDER BY appointment_date DESC";

                MySqlCommand cmd = new MySqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@email", Session["UserEmail"].ToString());

                gvAppointments.DataSource = cmd.ExecuteReader();
                gvAppointments.DataBind();
            }
        }

        protected void gvAppointments_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "CancelAppointment")
            {
                int id = Convert.ToInt32(e.CommandArgument);

                using (MySqlConnection conn = new MySqlConnection(connStr))
                {
                    conn.Open();

                    // Instead of deleting, better to update status
                    string query = "UPDATE appointments SET status='Cancelled' WHERE id=@id";

                    MySqlCommand cmd = new MySqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@id", id);

                    cmd.ExecuteNonQuery();
                }

                LoadAppointments();
            }
        }
    }
}