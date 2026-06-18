using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MySql.Data.MySqlClient;
using System.Configuration;
using System.Data;

namespace PROJECT
{
    public partial class DRDASH : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "doctor")
            {
                Response.Redirect("DOCTORLOGIN.aspx");
            }

            if (!IsPostBack)
            {
                LoadDoctorAppointments();
            }
        }

        private void LoadDoctorAppointments()
        {
            string doctorName = Session["DoctorName"].ToString();

            using (MySqlConnection conn = new MySqlConnection(connStr))
            {
                conn.Open();

                string query = @"SELECT 
                                patient_name,
                                patient_phone,
                                appointment_date,
                                appointment_time,
                                status,
                                message
                                FROM appointments
                                WHERE doctor_name = @DoctorName
                                ORDER BY appointment_date DESC";

                MySqlCommand cmd = new MySqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@DoctorName", doctorName);

                MySqlDataAdapter da = new MySqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvDoctorAppointments.DataSource = dt;
                gvDoctorAppointments.DataBind();
            }
        }
    }
}