<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DOCTORS.aspx.cs" Inherits="PROJECT.DOCTORS" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Our Doctors - SmileCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .card {
            border-radius: 20px;
            transition: 0.3s;
            height: 100%;
        }

        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.15);
        }

        .doctor-img {
            height: 250px;
            object-fit: cover;
            border-top-left-radius: 20px;
            border-top-right-radius: 20px;
        }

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
    </style>
</head>

<body>
<form runat="server">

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
        <li class="nav-item"><a class="nav-link" href="ABOUT.aspx">About</a></li>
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

<!-- ===== DOCTORS SECTION ===== -->
<section class="py-5 bg-light text-center">
<div class="container">
<h2 class="mb-5 fw-bold">Meet Our Expert Dentists</h2>

<div class="row g-4">

<!-- Dr. Santa Maria -->
<div class="col-lg-4 col-md-6">
    <a href="D3.aspx" class="text-decoration-none text-dark">
        <div class="card shadow">
            <img src="4.jpg" class="card-img-top doctor-img" />
            <div class="card-body">
                <h5 class="card-title">Dr. Santa Maria</h5>
                <p class="fw-semibold">General & Preventive Dentist</p>
                <p class="text-muted">
                    Specialist in Checkups, Cleaning, X-rays, Fluoride Treatment & Preventive Care.
                </p>
            </div>
        </div>
    </a>
</div>

<!-- Dr. Manish Gupta -->
<div class="col-lg-4 col-md-6">
    <a href="D2.aspx" class="text-decoration-none text-dark">
        <div class="card shadow">
            <img src="3.jpg" class="card-img-top doctor-img" />
            <div class="card-body">
                <h5 class="card-title">Dr. Manish Gupta</h5>
                <p class="fw-semibold">Restorative Dentist</p>
                <p class="text-muted">
                    Expert in Fillings, Crowns, Bridges, Dentures & Gum Treatments.
                </p>
            </div>
        </div>
    </a>
</div>

<!-- Dr. Kunal Mehta -->
<div class="col-lg-4 col-md-6">
    <a href="D4.aspx" class="text-decoration-none text-dark">
        <div class="card shadow">
            <img src="10.jpeg" class="card-img-top doctor-img" />
            <div class="card-body">
                <h5 class="card-title">Dr. Kunal Mehta</h5>
                <p class="fw-semibold">Implant & Endodontic Specialist</p>
                <p class="text-muted">
                    Specialist in Root Canal Treatment, Dental Implants & Oral Surgery.
                </p>
            </div>
        </div>
    </a>
</div>

<!-- Dr. Priya Patel -->
<div class="col-lg-4 col-md-6">
    <a href="D5.aspx" class="text-decoration-none text-dark">
        <div class="card shadow">
            <img src="9.jpg" class="card-img-top doctor-img" />
            <div class="card-body">
                <h5 class="card-title">Dr. Priya Patel</h5>
                <p class="fw-semibold">Orthodontist</p>
                <p class="text-muted">
                    Specialist in Braces, Clear Aligners, Retainers & TMJ Treatment.
                </p>
            </div>
        </div>
    </a>
</div>

<!-- Dr. Olivia Smith -->
<div class="col-lg-4 col-md-6">
    <a href="D1.aspx" class="text-decoration-none text-dark">
        <div class="card shadow">
            <img src="6.jpg" class="card-img-top doctor-img" />
            <div class="card-body">
                <h5 class="card-title">Dr. Olivia Smith</h5>
                <p class="fw-semibold">Cosmetic Dentist</p>
                <p class="text-muted">
                    Specialist in Teeth Whitening, Veneers, Gum Contouring & Smile Makeovers.
                </p>
            </div>
        </div>
    </a>
</div>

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
        <li><a href="ABOUT.aspx">About</a></li>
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

  <div class="footer-bottom">
    © 2026 SmileCare Dental Clinic. All rights reserved.
  </div>
</footer>

<script src="bootstrap/js/bootstrap.bundle.min.js"></script>

</form>
</body>
</html>