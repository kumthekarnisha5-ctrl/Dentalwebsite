<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CONTACT.aspx.cs" Inherits="PROJECT.CONTACT" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SmileCare Dental Clinic</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <!-- Bootstrap 5 CSS -->
    <link href="bootstrap\css\bootstrap.min.css" rel="stylesheet" />

    <style>
        .contact-section {
            padding: 60px 20px;
            background: #e3f6ff;
            background-image:url('11.JPG');
            background-size:cover;
            background-position:center;
        }

        .contact-container {
            max-width: 1100px;
            margin: auto;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            align-items: center;
        }

        .contact-info h2 {
            font-size: 32px;
            margin-bottom: 10px;
        }

        .contact-info p {
            margin-bottom: 20px;
            color: #555;
        }

        .contact-info ul li {
            margin-bottom: 10px;
        }

        .contact-form input,
        .contact-form select,
        .contact-form textarea {
            width: 100%;
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 15px;
        }

        .contact-form button {
            background: #ffc107;
            border: none;
            padding: 14px;
            width: 100%;
            font-size: 16px;
            font-weight: bold;
            border-radius: 6px;
            cursor: pointer;
        }

        .contact-form button:hover {
            background: #e0a800;
        }
            /* Footer styles */
.footer {
  background: #343940;
  color: #fff;
  padding: 50px 20px 20px;
}

.footer-container {
  max-width: 1200px;
  margin: auto;
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 30px;
}

.footer-col h3,
.footer-col h4 {
  margin-bottom: 15px;
}

.footer-col p,
.footer-col li {
  font-size: 14px;
  color: #e0e0e0;
}

.footer-col ul {
  list-style: none;
  padding: 0;
}

.footer-col ul li {
  margin-bottom: 10px;
}

.footer-col ul li a {
  color: #e0e0e0;
  text-decoration: none;
}

.footer-col ul li a:hover {
  text-decoration: underline;
}

.footer-bottom {
  border-top: 1px solid rgba(255, 255, 255, 0.2);
  margin-top: 30px;
  padding-top: 15px;
  text-align: center;
  font-size: 13px;
  color: #ccc;
}

@media (max-width: 768px) {
  .footer-container {
    grid-template-columns: 1fr 1fr;
  }
}

@media (max-width: 480px) {
  .footer-container {
    grid-template-columns: 1fr;
  }
}
    </style>
</head>

<body>
    <form id="form1" runat="server">

                       <!-- ===== NAVBAR ===== -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand fw-bold" href="Home.aspx">SmileCare</a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
      <ul class="navbar-nav align-items-center">
        <li class="nav-item"><a class="nav-link active" href="Home.aspx">Home</a></li>

        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
            About
          </a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="ABOUT.aspx">About Us</a></li>
            <li><a class="dropdown-item" href="DOCTORS.aspx">Our Doctors</a></li>
          </ul>
        </li>

        <li class="nav-item"><a class="nav-link" href="SERVICES.aspx">Services</a></li>
        <li class="nav-item"><a class="nav-link" href="BOOKING.aspx">Book Appointment</a></li>
        <li class="nav-item"><a class="nav-link" href="CONTACT.aspx">Contact</a></li>

          <li class="nav-item ms-2">
  <a href="ADMINLOGIN.aspx" class="btn btn-warning btn-sm">AdminLogin</a>
</li>
        <li class="nav-item ms-2">
          <a href="LOGIN.aspx" class="btn btn-warning btn-sm">Login</a>
        </li>
      </ul>
    </div>
  </div>
</nav>
        <section class="contact-section">
            <div class="contact-container">

                <div class="contact-info">
                    <h2>Get in Touch</h2>
                    <p>
                        Have questions or need an appointment?
                        Fill out the form and we’ll contact you shortly.
                    </p>

                    <ul>
                        <li><strong>📍 Address:</strong> 123 Smile Street, City</li>
                        <li><strong>📞 Phone:</strong> +1 234 567 890</li>
                        <li><strong>📧 Email:</strong> info@smilecare.com</li>
                    </ul>
                </div>

                <div class="contact-form">

                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control"
                        placeholder="Full Name"></asp:TextBox>

                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                        placeholder="Email Address" TextMode="Email"></asp:TextBox>

                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"
                        placeholder="Phone Number" TextMode="Phone"></asp:TextBox>

                    <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-control">
                        <asp:ListItem Text="Select Subject" Value="" />
                        <asp:ListItem Text="General Inquiry" />
                        <asp:ListItem Text="Appointment Request" />
                        <asp:ListItem Text="Emergency" />
                    </asp:DropDownList>

                    <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control"
                        placeholder="Your Message" TextMode="MultiLine" Rows="5"></asp:TextBox>

                    <asp:Button ID="btnSubmit" runat="server" Text="Send Message"
                        CssClass="btn btn-warning w-100"
                        OnClick="btnSubmit_Click" />

                </div>
            </div>
        </section>

        <!-- ===== FOOTER ===== -->
<footer class="footer">
  <div class="footer-container">

    <div class="footer-col">
      <h3>SmileCare</h3>
      <p>Your trusted dental clinic providing quality and comfortable care.</p>
    </div>

    <div class="footer-col">
      <h4>Quick Links</h4>
      <ul>
        <li><a href="HOME.aspx">Home</a></li>
        <li><a href="ANOUT.aspx">About</a></li>
        <li><a href="SERVICES.aspx">Services</a></li>
        <li><a href="BOOKING.aspx">Book Appointment</a></li>
      </ul>
    </div>

    <div class="footer-col">
      <h4>Services</h4>
      <ul>
               <li><a href="S1.aspx">Preventive and Diagnostic Services</a></li>
<li><a href="S2.aspx">Restorative Services</a></li>
<li><a href="S3.aspx">Cosmetic Dentistry</a></li>
<li><a href="S4.aspx">Orthodontics</a></li>
          <li><a href="S5.aspx">Oral Surgery</a></li>
<li><a href="S6.aspx">Emergency & Specialized Services</a></li>
      </ul>
    </div>

    <div class="footer-col">
      <h4>Contact Us</h4>
      <p>📍 123 Smile Street, City</p>
      <p>📞 +1 234 567 890</p>
      <p>📧 info@smilecare.com</p>
    </div>

  </div>
  <p class="mb-0">&copy; 2026 SmileCare Dental Clinic. All rights reserved.</p>
</footer>
    </form>
    <script src="bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>
