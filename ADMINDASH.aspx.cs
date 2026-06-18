using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using MySql.Data.MySqlClient;

namespace PROJECT
{
    public partial class ADMINDASH : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "admin")
                Response.Redirect("ADMINLOGIN.aspx");

            if (!IsPostBack)
            {
                pnlUsers.Visible = false;
                pnlAppointments.Visible = true;
                pnlContact.Visible = false;
                Session["SelectedDoctor"] = "All Doctors";

                LoadDoctorCards();
                LoadAppointments();
            }
        }

        protected void btnAppointments_Click(object sender, EventArgs e)
        {
            pnlUsers.Visible = false;
            pnlAppointments.Visible = true;
            pnlContact.Visible = false;
            LoadDoctorCards();
            LoadAppointments();
        }

        private void LoadDoctorCards()
        {
            using (MySqlConnection conn = new MySqlConnection(connStr))
            {
                conn.Open();

                string query = "SELECT doctor_name FROM doctors ORDER BY doctor_name";
                MySqlDataAdapter da = new MySqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Add All Doctors at top
                DataRow row = dt.NewRow();
                row["doctor_name"] = "All Doctors";
                dt.Rows.InsertAt(row, 0);

                rptDoctors.DataSource = dt;
                rptDoctors.DataBind();
            }
        }

        protected void rptDoctors_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "FilterDoctor")
            {
                string doctor = e.CommandArgument.ToString();
                Session["SelectedDoctor"] = doctor;
                if (doctor == "All Doctors") LoadAppointments();
                else LoadAppointments(doctor);
                LoadDoctorCards();
            }
        }

        private void LoadAppointments(string doctorName = "")
        {
            using (MySqlConnection conn = new MySqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT * FROM appointments";
                if (!string.IsNullOrEmpty(doctorName))
                    query += " WHERE doctor_name=@DoctorName";

                MySqlCommand cmd = new MySqlCommand(query, conn);
                if (!string.IsNullOrEmpty(doctorName))
                    cmd.Parameters.AddWithValue("@DoctorName", doctorName);

                MySqlDataAdapter da = new MySqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvAppointments.DataSource = dt;
                gvAppointments.DataBind();

                lblTotalAppointments.Text = dt.Rows.Count.ToString();
            }
        }

        protected void gvAppointments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            using (MySqlConnection conn = new MySqlConnection(connStr))
            {
                conn.Open();

                if (e.CommandName == "Approve")
                {
                    string query = "UPDATE appointments SET status='Approved' WHERE id=@id";
                    MySqlCommand cmd = new MySqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.ExecuteNonQuery();
                }
                else if (e.CommandName == "CompleteAppt")
                {
                    string query = "UPDATE appointments SET status='Completed' WHERE id=@id";
                    MySqlCommand cmd = new MySqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.ExecuteNonQuery();
                }
                else if (e.CommandName == "DeleteAppt")
                {
                    string query = "DELETE FROM appointments WHERE id=@id";
                    MySqlCommand cmd = new MySqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.ExecuteNonQuery();
                }
            }

            string selectedDoctor = Session["SelectedDoctor"]?.ToString();
            if (selectedDoctor == "All Doctors" || string.IsNullOrEmpty(selectedDoctor))
                LoadAppointments();
            else
                LoadAppointments(selectedDoctor);
        }

        protected void btnUsers_Click(object sender, EventArgs e)
        {
            pnlUsers.Visible = true;
            pnlAppointments.Visible = false;
            pnlContact.Visible = false;
            LoadUsers();
        }

        private void LoadUsers()
        {
            using (MySqlConnection conn = new MySqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT id, remail, role FROM reg";
                MySqlDataAdapter da = new MySqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvUsers.DataSource = dt;
                gvUsers.DataBind();
            }
        }

        protected void btnContact_Click(object sender, EventArgs e)
        {
            pnlUsers.Visible = false;
            pnlAppointments.Visible = false;
            pnlContact.Visible = true;
            LoadContact();
        }

        private void LoadContact()
        {
            using (MySqlConnection conn = new MySqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT * FROM con";
                MySqlDataAdapter da = new MySqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvContact.DataSource = dt;
                gvContact.DataBind();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("HOME.aspx");
        }

        protected string GetStatusColor(string status)
        {
            if (status == "Approved") return "color:green; font-weight:bold;";
            else if (status == "Cancelled") return "color:red; font-weight:bold;";
            else if (status == "Completed") return "color:blue; font-weight:bold;";
            else return "color:orange; font-weight:bold;";
        }

        protected string GetDoctorCardClass(string doctorName)
        {
            if (Session["SelectedDoctor"] != null && Session["SelectedDoctor"].ToString() == doctorName)
                return "doctor-card selected-card";
            return "doctor-card";
        }
    }
}