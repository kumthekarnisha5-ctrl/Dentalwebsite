<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ADMINDASH.aspx.cs" Inherits="PROJECT.ADMINDASH" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard</title>

    <style>
        body { 
            font-family: Arial; 
            background-color: #f4f9fd; 
            margin:0; 
        }

        h2 { margin-top: 10px; }

        /* Sidebar */
        .sidebar {
            width:220px; 
            background:#27549c;   /* Light Blue */
            padding:20px; 
            color:white;
        }

        .sidebar h3 { margin-top:0; }

        .menu-link {
            display:block;
            padding:10px 0;
            color:white;
            text-decoration:none;
            font-size:16px;
            cursor:pointer;
        }

        .menu-link:hover {
            text-decoration:underline;
            color:#eaf6ff;
        }

        /* Doctor Cards */
        .doctor-card {
            display:inline-block;
            padding:18px 22px;
            margin:10px;
            background:#ffffff;
            border:2px solid #cce6ff;
            border-radius:10px;
            text-decoration:none;
            color:#007acc;
            font-weight:600;
            font-size:16px;
            transition:0.3s ease;
            min-width:170px;
            text-align:center;
        }

        .doctor-card:hover {
            background:#27549c;
            color:white;
            transform:scale(1.05);
        }

        .selected-card {
            background:#27549c !important;
            color:white !important;
            border:2px solid #4da6ff !important;
        }

        /* Grid Header */
        .grid-header {
            background:#27549c !important;
            color:white !important;
        }

        .doctor-name { font-weight:bold; }

        .action-btn {
            padding:5px 10px;
            background:#3e96c2;
            border:none;
            cursor:pointer;
            border-radius:4px;
        }

        .action-btn:hover { background:#cce6ff; }

        .logout-btn {
            background:red;
            color:white;
            border:none;
            padding:8px;
            width:100%;
            cursor:pointer;
        }

        .menu-link-btn {
    display:block;
    width:100%;
    background:none;
    border:none;
    color:white;
    text-align:left;
    padding:10px 0;
    font-size:16px;
    cursor:pointer;
}

.menu-link-btn:hover {
    text-decoration:underline;
    color:#eaf6ff;
}
    </style>
</head>

<body>
<form id="form1" runat="server">
<div style="display:flex; min-height:100vh;">
    <!-- Sidebar -->
<div class="sidebar">
    <h3>Admin Panel</h3>
    <hr />

    <asp:Button ID="btnUsers" runat="server" 
        Text="Registered Users"
        OnClick="btnUsers_Click"
        CssClass="menu-link-btn" />

    <asp:Button ID="btnAppointments" runat="server" 
        Text="Appointments"
        OnClick="btnAppointments_Click"
        CssClass="menu-link-btn" />

    <asp:Button ID="btnContact" runat="server" 
        Text="Contact Messages"
        OnClick="btnContact_Click"
        CssClass="menu-link-btn" />

    <br /><br />

    <asp:Button ID="btnLogout" runat="server" 
        Text="Logout"
        OnClick="btnLogout_Click"
        CssClass="logout-btn" />
</div>

    <!-- Content -->
    <div style="flex:1; padding:30px; background:#f4f9fd;">

        <!-- Users Panel -->
        <asp:Panel ID="pnlUsers" runat="server" Visible="false">
            <h2>Registered Users</h2>
            <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="True" Width="100%"
                HeaderStyle-CssClass="grid-header"
                RowStyle-BackColor="White"
                AlternatingRowStyle-BackColor="#eef6ff">
            </asp:GridView>
        </asp:Panel>

        <!-- Appointments Panel -->
        <asp:Panel ID="pnlAppointments" runat="server" Visible="true">

            <h2>Appointments</h2>

            <!-- Doctor Cards -->
            <asp:Repeater ID="rptDoctors" runat="server" OnItemCommand="rptDoctors_ItemCommand">
                <ItemTemplate>
                    <asp:LinkButton ID="lnkDoctor" runat="server"
                        CommandName="FilterDoctor"
                        CommandArgument='<%# Eval("doctor_name") %>'
                        CssClass='<%# GetDoctorCardClass(Eval("doctor_name").ToString()) %>'>
                        <%# Eval("doctor_name") %>
                    </asp:LinkButton>
                </ItemTemplate>
            </asp:Repeater>

            <br /><br />
            <h3>Total Appointments: 
                <asp:Label ID="lblTotalAppointments" runat="server" Text="0"></asp:Label>
            </h3>
            <br />

            <asp:GridView ID="gvAppointments" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="id"
                OnRowCommand="gvAppointments_RowCommand"
                Width="100%"
                HeaderStyle-CssClass="grid-header"
                RowStyle-BackColor="White"
                AlternatingRowStyle-BackColor="#eef6ff">

                <Columns>
                    <asp:BoundField DataField="id" HeaderText="ID" />
                    <asp:BoundField DataField="patient_name" HeaderText="Patient" />

                    <asp:TemplateField HeaderText="Doctor">
                        <ItemTemplate>
                            <span class="doctor-name"><%# Eval("doctor_name") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="appointment_date" HeaderText="Date" />
                    <asp:BoundField DataField="appointment_time" HeaderText="Time" />

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span style='<%# GetStatusColor(Eval("status").ToString()) %>'>
                                <%# Eval("status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnApprove" runat="server"
                                Text="Approve"
                                CommandName="Approve"
                                CommandArgument='<%# Eval("id") %>'
                                CssClass="action-btn" />

                            <asp:Button ID="btnComplete" runat="server"
                                Text="Complete"
                                CommandName="CompleteAppt"
                                CommandArgument='<%# Eval("id") %>'
                                CssClass="action-btn" />

                            <asp:Button ID="btnDelete" runat="server"
                                Text="Delete"
                                CommandName="DeleteAppt"
                                CommandArgument='<%# Eval("id") %>'
                                CssClass="action-btn"
                                OnClientClick="return confirm('Are you sure you want to delete this appointment?');" />
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>
            </asp:GridView>

        </asp:Panel>

        <!-- Contact Panel -->
        <asp:Panel ID="pnlContact" runat="server" Visible="false">
            <h2>Contacts</h2>
            <asp:GridView ID="gvContact" runat="server" AutoGenerateColumns="True" Width="100%"
                HeaderStyle-CssClass="grid-header"
                RowStyle-BackColor="White"
                AlternatingRowStyle-BackColor="#eef6ff">
            </asp:GridView>
        </asp:Panel>

    </div>
</div>
</form>
</body>
</html>