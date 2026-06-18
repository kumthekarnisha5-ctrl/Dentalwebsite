<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DASHBOARDS.aspx.cs" Inherits="PROJECT.DASHBOARDS" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>User Dashboard</title>

    <!-- Bootstrap -->
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
</head>
<body>

<form id="form1" runat="server">

<div class="container mt-5">

    <h2 class="mb-4">
        <i class="fa fa-home me-2"></i> My Appointments
    </h2>

    <div class="mb-3">
        <asp:HyperLink 
            ID="btnBackHome" 
            runat="server" 
            NavigateUrl="~/Home.aspx" 
            CssClass="btn btn-primary">
            <i class="fa fa-arrow-left me-2"></i> Back to Home
        </asp:HyperLink>
    </div>

    <asp:GridView ID="gvAppointments" runat="server"
        AutoGenerateColumns="false"
        CssClass="table table-bordered table-striped"
        OnRowCommand="gvAppointments_RowCommand">

        <Columns>

            <asp:BoundField DataField="service_name" HeaderText="Service" />
            <asp:BoundField DataField="appointment_date" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
            <asp:BoundField DataField="appointment_time" HeaderText="Time" />
            <asp:BoundField DataField="doctor_name" HeaderText="Doctor" />
            <asp:BoundField DataField="status" HeaderText="Status" />

            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>
                    <asp:Button ID="btnCancel"
                        runat="server"
                        Text="Cancel"
                        CommandName="CancelAppointment"
                        CommandArgument='<%# Eval("id") %>'
                        CssClass="btn btn-danger btn-sm"
                        OnClientClick="return confirm('Are you sure you want to cancel this appointment?');" />
                </ItemTemplate>
            </asp:TemplateField>

        </Columns>

    </asp:GridView>

</div>

</form>

</body>
</html>