<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DRDASH.aspx.cs" Inherits="PROJECT.DRDASH" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Doctor Dashboard</title>
</head>
<body>
<form id="form1" runat="server">

<h2>My Appointments</h2>

<asp:GridView ID="gvDoctorAppointments" runat="server"
    AutoGenerateColumns="True"
    Width="100%">
</asp:GridView>

</form>
</body>
</html>