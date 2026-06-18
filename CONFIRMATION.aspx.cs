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
    public partial class CONFIRMATION : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];

                if (!string.IsNullOrEmpty(id))
                {
                    LoadBookingDetails(id);
                }
                else
                {
                    Response.Redirect("HOME.aspx");
                }
            }
        }

        private void LoadBookingDetails(string id)
        {
            string connStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

            using (MySqlConnection con = new MySqlConnection(connStr))
            {
                con.Open();

                string query = "SELECT patient_name, doctor_name, appointment_date, appointment_time FROM appointments WHERE id=@Id";

                MySqlCommand cmd = new MySqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Id", id);

                MySqlDataReader dr = cmd.ExecuteReader();

                if (dr.HasRows)
                {
                    dr.Read();

                    lblName.Text = dr["patient_name"].ToString();
                    lblDoctor.Text = dr["doctor_name"].ToString();
                    lblDateTime.Text =
                        Convert.ToDateTime(dr["appointment_date"]).ToString("dd MMM yyyy")
                        + " - " + dr["appointment_time"].ToString();
                }
                else
                {
                    lblName.Text = "No Data Found";
                }
            }
        }

        protected void btnDone_Click(object sender, EventArgs e)
        {
            Response.Redirect("HOME.aspx");
        }
    }
}