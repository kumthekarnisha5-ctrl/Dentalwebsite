<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyAppointments.aspx.cs" Inherits="PROJECT.MyAppointments" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Appointments</title>
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background-color: #f4f6f9;
        }

        .container-box {
            width: 80%;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="container-box">
            <h2>My Appointments</h2>

            <asp:GridView ID="gvAppointments" runat="server"
                CssClass="table table-bordered"
                AutoGenerateColumns="False"
                DataKeyNames="id"
                OnRowCommand="gvAppointments_RowCommand">

                <Columns>
                    <asp:BoundField DataField="appointment_date" HeaderText="Date" />
                    <asp:BoundField DataField="appointment_time" HeaderText="Time" />
                    <asp:BoundField DataField="doctor_name" HeaderText="Doctor" />
                    <asp:BoundField DataField="status" HeaderText="Status" />

                    <asp:ButtonField Text="Cancel"
                        CommandName="CancelAppointment"
                        ButtonType="Button" />
                </Columns>

            </asp:GridView>
        </div>

    </form>
</body>
</html>