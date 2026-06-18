<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CONFIRMATION.aspx.cs" Inherits="PROJECT.CONFIRMATION" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Booking Confirmation</title>
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body style="background:#f4f7fb;">

<form runat="server">

<div style="max-width:800px;margin:60px auto;background:white;padding:40px;border-radius:12px;box-shadow:0 10px 30px rgba(0,0,0,0.08);text-align:center;">

    <h1 style="color:#007bff;">Thank You!</h1>

    <p style="color:green;font-weight:bold;font-size:18px;">
        Your appointment booked successfully.
    </p>

    <hr style="margin:30px 0;" />

    <div class="row text-center">

        <div class="col-md-4">
            <strong>Patient Name</strong>
            <p><asp:Label ID="lblName" runat="server" /></p>
        </div>

        <div class="col-md-4">
            <strong>Doctor</strong>
            <p><asp:Label ID="lblDoctor" runat="server" /></p>
        </div>

        <div class="col-md-4">
            <strong>Date & Time</strong>
            <p><asp:Label ID="lblDateTime" runat="server" /></p>
        </div>

    </div>

    <br /><br />

    <asp:Button ID="btnDone" 
        runat="server" 
        Text="Done" 
        CssClass="btn btn-primary"
        OnClick="btnDone_Click" />

</div>

</form>
</body>
</html>