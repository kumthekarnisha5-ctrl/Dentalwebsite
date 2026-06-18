using MySql.Data.MySqlClient;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PROJECT
{
    public partial class BOOKING : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("LOGIN.aspx");
            }

            if (!IsPostBack)
            {
                LoadServices();
                txtEmail.Text = Session["UserEmail"].ToString(); // Auto-fill email
                txtEmail.ReadOnly = true;
            }
        }

        private void LoadServices()
        {
            string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

            using (MySqlConnection con = new MySqlConnection(connStr))
            {
                con.Open();

                string query = "SELECT service_name FROM services";
                MySqlCommand cmd = new MySqlCommand(query, con);
                MySqlDataReader dr = cmd.ExecuteReader();

                ddlService.Items.Clear();
                ddlService.Items.Add(new ListItem("Select Service", ""));

                while (dr.Read())
                {
                    ddlService.Items.Add(
                        new ListItem(
                            dr["service_name"].ToString(),
                            dr["service_name"].ToString()
                        ));
                }
            }
        }

        protected void ddlService_SelectedIndexChanged(object sender, EventArgs e)
        {
            doctorStep.Visible = true;
            dateStep.Visible = true;
            timeStep.Visible = true;

            string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

            using (MySqlConnection con = new MySqlConnection(connStr))
            {
                con.Open();

                string query = "SELECT doctor_name FROM doctors WHERE service_id = (SELECT service_id FROM services WHERE service_name=@sname)";
                MySqlCommand cmd = new MySqlCommand(query, con);
                cmd.Parameters.AddWithValue("@sname", ddlService.SelectedItem.Text);

                MySqlDataReader dr = cmd.ExecuteReader();

                ddlDoctor.Items.Clear();
                ddlDoctor.Items.Add(new ListItem("Select Doctor", ""));

                while (dr.Read())
                {
                    ddlDoctor.Items.Add(
                        new ListItem(
                            dr["doctor_name"].ToString(),
                            dr["doctor_name"].ToString()
                        ));
                }
            }
        }

        protected void ddlDoctor_SelectedIndexChanged(object sender, EventArgs e)
        {
            dateStep.Visible = true;
        }

        protected void txtDate_TextChanged(object sender, EventArgs e)
        {
            timeStep.Visible = true;
            LoadAvailableSlots();
        }

        private void LoadAvailableSlots()
        {
            List<object> slots = new List<object>();

            List<string> allSlots = new List<string>
            {
                "08:00 AM - 08:30 AM",
                "08:30 AM - 09:00 AM",
                "09:00 AM - 09:30 AM",
                "09:30 AM - 10:00 AM",
                "10:00 AM - 10:30 AM",
                "10:30 AM - 11:00 AM",
                "11:00 AM - 11:30 AM",
                "11:30 AM - 12:00 PM",
                "12:00 PM - 12:30 PM",
                "12:30 PM - 01:00 PM",
                "03:00 PM - 03:30 PM",
                "03:30 PM - 04:00 PM",
                "04:00 PM - 04:30 PM",
                "04:30 PM - 05:00 PM",
                "05:00 PM - 05:30 PM"
            };

            string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

            using (MySqlConnection con = new MySqlConnection(connStr))
            {
                con.Open();

                foreach (string slot in allSlots)
                {
                    string query = @"SELECT COUNT(*) FROM appointments
                                     WHERE appointment_date=@Date
                                     AND appointment_time=@Time
                                     AND doctor_name=@DoctorName";

                    MySqlCommand cmd = new MySqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Date", Convert.ToDateTime(txtDate.Text));
                    cmd.Parameters.AddWithValue("@Time", slot);
                    cmd.Parameters.AddWithValue("@DoctorName", ddlDoctor.SelectedItem.Text);

                    int count = Convert.ToInt32(cmd.ExecuteScalar());

                    slots.Add(new
                    {
                        time = slot,
                        booked = count > 0
                    });
                }
            }

            rptSlots.DataSource = slots;
            rptSlots.DataBind();
        }
        protected void cvTime_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrEmpty(selectedTime.Value);
        }
        protected void btnBook_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = Session["UserEmail"].ToString();
            string phone = txtPhone.Text.Trim();
            string date = txtDate.Text.Trim();
            string time = selectedTime.Value;
            string message = txtMessage.Text.Trim();

            if (ddlDoctor.SelectedIndex == 0)
                return;

            string doctorName = ddlDoctor.SelectedItem.Text;
            string serviceName = ddlService.SelectedItem.Text;

            if (string.IsNullOrEmpty(name) ||
                string.IsNullOrEmpty(date) ||
                string.IsNullOrEmpty(time))
                return;

            string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;
            long bookingId = 0;

            using (MySqlConnection con = new MySqlConnection(connStr))
            {
                con.Open();

                string query = @"INSERT INTO appointments
        (patient_name, patient_email, patient_phone,
         appointment_date, appointment_time,
         message, doctor_name, service_name, status)
        VALUES
        (@Name, @Email, @Phone,
         @Date, @Time,
         @Message, @DoctorName, @ServiceName, 'Booked')";

                MySqlCommand cmd = new MySqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Phone", phone);
                cmd.Parameters.AddWithValue("@Date", Convert.ToDateTime(date));
                cmd.Parameters.AddWithValue("@Time", time);
                cmd.Parameters.AddWithValue("@Message", message);
                cmd.Parameters.AddWithValue("@DoctorName", doctorName);
                cmd.Parameters.AddWithValue("@ServiceName", serviceName);

                cmd.ExecuteNonQuery();

                bookingId = cmd.LastInsertedId;   // ✅ THIS IS THE FIX
            }

            Response.Redirect("CONFIRMATION.aspx?id=" + bookingId);
        }
    }
}