<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BOOKING.aspx.cs" Inherits="PROJECT.BOOKING" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<title>Book an Appointment</title>

<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet"/>

<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css">
<script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>

<style>

body{
background:#f4f7fb;
font-family:Arial, Helvetica, sans-serif;
}

.appointment-section{
padding:60px 20px;
}

.appointment-container{
max-width:700px;
margin:auto;
background:#ffffff;
padding:40px;
border-radius:12px;
box-shadow:0 10px 30px rgba(0,0,0,0.08);
}

.appointment-container h2{
text-align:center;
margin-bottom:30px;
font-weight:600;
color:#333;
}

.appointment-container input,
.appointment-container select,
.appointment-container textarea{
width:100%;
padding:12px;
margin-bottom:15px;   /* small space between fields */
border-radius:6px;
border:1px solid #ccc;
font-size:14px;
}

.validator{
color:red;
font-size:12px;
display:block;
margin-top:-4px;     /* keeps error close to textbox */
margin-bottom:6px;   /* small gap before next field */
line-height:1.2;
}

.validator:empty{
display:none;
}


.btn-book{
background:linear-gradient(45deg,#007bff,#00c6ff);
color:white;
border:none;
padding:14px;
width:100%;
font-weight:bold;
border-radius:6px;
cursor:pointer;
}

.btn-book:hover{
opacity:0.9;
}

.slot-container{
display:grid;
grid-template-columns:repeat(3,1fr);
gap:10px;
margin-top:10px;
}

.slot-box{
padding:8px 10px;
border:1px solid #e2e2e2;
border-radius:6px;
background:#fafafa;
cursor:pointer;
font-size:13px;
text-align:center;
transition:0.2s;
}

.slot-box:hover{
background:#007bff;
color:white;
}

.slot-selected{
background:#28a745 !important;
color:white;
}

.slot-disabled{
background:#e9ecef;
color:#999;
cursor:not-allowed;
border:1px dashed #ccc;
}

.slot-disabled:hover{
background:#e9ecef;
color:#999;
}

</style>

</head>

<body>

<form id="form1" runat="server">

<section class="appointment-section">

<div class="appointment-container">

<h2>Book Appointment</h2>

<!-- NAME -->

<asp:TextBox ID="txtName" runat="server" placeholder="Full Name"></asp:TextBox>
<asp:RequiredFieldValidator ID="rfvName" runat="server"
ControlToValidate="txtName"
ErrorMessage="Full Name is required"
CssClass="validator"
    Display="Dynamic"/>

<!-- EMAIL -->

<asp:TextBox ID="txtEmail" runat="server" TextMode="Email" placeholder="Email"></asp:TextBox>
<asp:RequiredFieldValidator ID="rfvEmail" runat="server"
ControlToValidate="txtEmail"
ErrorMessage="Email is required"
CssClass="validator"
    Display="Dynamic"/>

<asp:RegularExpressionValidator ID="revEmail" runat="server"
ControlToValidate="txtEmail"
ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*.\w+([-.]\w+)*"
ErrorMessage="Invalid email format"
CssClass="validator"
    Display="Dynamic"/>

<!-- PHONE -->

<asp:TextBox ID="txtPhone" runat="server" placeholder="Phone"></asp:TextBox>
<asp:RequiredFieldValidator ID="rfvPhone" runat="server"
ControlToValidate="txtPhone"
ErrorMessage="Phone number required"
CssClass="validator"
    Display="Dynamic"/>

<asp:RegularExpressionValidator ID="revPhone" runat="server"
ControlToValidate="txtPhone"
ValidationExpression="^\d{10}$"
ErrorMessage="Enter valid 10 digit phone number"
CssClass="validator"
    Display="Dynamic"/>

<!-- SERVICE -->

<asp:DropDownList
ID="ddlService"
runat="server"
AutoPostBack="true"
OnSelectedIndexChanged="ddlService_SelectedIndexChanged">
</asp:DropDownList>

<asp:RequiredFieldValidator
ID="rfvService"
runat="server"
ControlToValidate="ddlService"
InitialValue=""
ErrorMessage="Please select a service"
CssClass="validator"
    Display="Dynamic"/>

<!-- DOCTOR -->

<div id="doctorStep" runat="server" visible="false">

<asp:DropDownList
ID="ddlDoctor"
runat="server"
AutoPostBack="true"
OnSelectedIndexChanged="ddlDoctor_SelectedIndexChanged">
</asp:DropDownList>

<asp:RequiredFieldValidator
ID="rfvDoctor"
runat="server"
ControlToValidate="ddlDoctor"
InitialValue=""
ErrorMessage="Please select a doctor"
CssClass="validator"
    Display="Dynamic"/>

</div>

<!-- DATE -->

<div id="dateStep" runat="server" visible="false">

<asp:TextBox
ID="txtDate"
runat="server"
placeholder="Select Date"
AutoPostBack="true"
OnTextChanged="txtDate_TextChanged">
</asp:TextBox>

<asp:RequiredFieldValidator
ID="rfvDate"
runat="server"
ControlToValidate="txtDate"
ErrorMessage="Please select appointment date"
CssClass="validator"
    Display="Dynamic"/>

</div>

<!-- TIME SLOT -->

<div id="timeStep" runat="server" visible="false">

<asp:HiddenField ID="selectedTime" runat="server"/>

<asp:CustomValidator
ID="cvTime"
runat="server"
ErrorMessage="Please select a time slot"
CssClass="validator"
ClientValidationFunction="validateTimeSlot"
OnServerValidate="cvTime_ServerValidate"
    Display="Dynamic"/>

<div class="slot-container">

<asp:Repeater ID="rptSlots" runat="server">

<ItemTemplate>

<div class='slot-box <%# (bool)Eval("booked") ? "slot-disabled" : "" %>'
     <%# !(bool)Eval("booked") ? "onclick=\"selectSlot('" + Eval("time") + "',this)\"" : "" %>>

<div class="slot-time">
<%# Eval("time") %>
</div>

<%# (bool)Eval("booked") ? "<div style='font-size:11px;color:red;'>Booked</div>" : "" %>

</div>

</ItemTemplate>

</asp:Repeater>

</div>

</div>
    

<!-- MESSAGE -->

<asp:TextBox
ID="txtMessage"
runat="server"
TextMode="MultiLine"
Rows="4"
placeholder="Message (Optional)">
</asp:TextBox>

<!-- BUTTON -->

<asp:Button
ID="btnBook"
runat="server"
Text="Book Appointment"
CssClass="btn-book"
OnClick="btnBook_Click"/>

</div>

</section>

</form>

<script>

flatpickr("#<%=txtDate.ClientID%>",{
minDate:"today",
dateFormat:"Y-m-d"
});

function selectSlot(time,element){

document.getElementById("<%=selectedTime.ClientID%>").value = time;

let slots = document.querySelectorAll(".slot-box");
slots.forEach(s => s.classList.remove("slot-selected"));

element.classList.add("slot-selected");

}

function validateTimeSlot(sender,args){

var time = document.getElementById("<%=selectedTime.ClientID%>").value;

        if (time === "")
            args.IsValid = false;
        else
            args.IsValid = true;

    }

</script>

</body>
</html>
