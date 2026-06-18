<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="USERDASH.aspx.cs" Inherits="PROJECT.USERDASH" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>User Dashboard</title>
<style>
body{font-family:Arial;background:#f4f4f4;}
.sidebar{width:220px;background:#2c3e50;color:white;padding:20px;}
.content{flex:1;padding:30px;background:#ecf0f1;}
</style>
</head>

<body>

<form runat="server">

<div style="display:flex; min-height:600px;">

<!-- Sidebar -->

<div class="sidebar">

<h3>User Panel</h3>
<hr/>

<asp:Button ID="btnBook" runat="server" Text="Book Appointment" OnClick="btnBook_Click" Style="width:100%;margin-bottom:10px;" />

<asp:Button ID="btnMyAppointments" runat="server" Text="My Appointments" OnClick="btnMyAppointments_Click" Style="width:100%;margin-bottom:10px;" />

<asp:Button ID="btnLogout" runat="server" Text="Logout" OnClick="btnLogout_Click" Style="width:100%;background:red;color:white;" />

</div>

<!-- Content Area -->

<div class="content">

<asp:Panel ID="pnlBook" runat="server" Visible="false">
<h2>Book Appointment</h2>

Date:
<asp:TextBox ID="txtDate" runat="server" /><br/><br/>

Time:
<asp:TextBox ID="txtTime" runat="server" /><br/><br/>

<asp:Button ID="btnSubmit" runat="server" Text="Book" OnClick="btnSubmit_Click" />

</asp:Panel>

<asp:Panel ID="pnlAppointments" runat="server" Visible="false">
<h2>My Appointments</h2>

<asp:GridView ID="gvMyAppointments" runat="server"
    AutoGenerateColumns="False"
    DataKeyNames="id"
    OnRowCommand="gvMyAppointments_RowCommand"
    Width="100%">

    <Columns>

        <asp:BoundField DataField="id" HeaderText="ID" />
        <asp:BoundField DataField="patient_name" HeaderText="Name" />
        <asp:BoundField DataField="appointment_date" HeaderText="Date" />
        <asp:BoundField DataField="appointment_time" HeaderText="Time" />
        <asp:BoundField DataField="status" HeaderText="Status" />

        <asp:TemplateField HeaderText="Action">
            <ItemTemplate>

                <asp:Button runat="server"
                    Text="Cancel"
                    CommandName="CancelAppointment"
                    CommandArgument='<%# Eval("id") %>'
                    BackColor="Red"
                    ForeColor="White" />

            </ItemTemplate>
        </asp:TemplateField>

    </Columns>

</asp:GridView>
</asp:Panel>

</div>

</div>

</form>

</body>
</html>