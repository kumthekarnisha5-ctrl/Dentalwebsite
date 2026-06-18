<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ABOUT.aspx.cs" Inherits="PROJECT.ABOUT" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <!-- Bootstrap 5 -->
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .hero {
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('8.jpg');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 100px 20px;
        }
        .section-title {
            font-weight: 700;
            margin-bottom: 30px;
        }
        .icon-box {
            padding: 30px;
            border-radius: 15px;
            background: #e1e3e6;
            transition: 0.3s;
        }
        .icon-box:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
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
    <a class="navbar-brand fw-bold" href="HOME.aspx">SmileCare</a>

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

        <!-- HERO -->
<section class="hero text-center">
    <div class="container">
        <h1 class="display-4 fw-bold">Welcome to SmileCare Dental Clinic</h1>
        <p class="lead">Creating Confident & Healthy Smiles Since 2010</p>
    </div>
</section>

<!-- ABOUT CONTENT -->
<section class="py-5">
    <div class="container text-center">
        <h2 class="section-title">Who We Are</h2>
        <p class="lead">
           <b>SmileCare Dental Clinic is dedicated to providing high-quality dental care 
            with advanced technology and compassionate service. 
            Our experienced dentists ensure comfortable treatments in a friendly environment.</b> 
        </p>
    </div>
</section>

<!-- WHY CHOOSE US -->
<section class="py-5 bg-light">
    <div class="container">
        <h2 class="text-center section-title">Why Choose Us?</h2>
        <div class="row g-4 text-center">

            <div class="col-md-4">
                <div class="icon-box">
                    <h4>🦷 Advanced Technology</h4>
                    <p>Modern equipment for accurate diagnosis and pain-free treatments.</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="icon-box">
                    <h4>👨‍⚕️ Expert Dentists</h4>
                    <p>Highly qualified and experienced dental professionals.</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="icon-box">
                    <h4>😊 Patient Comfort</h4>
                    <p>Relaxing environment with personalized care for every patient.</p>
                </div>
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
          <li><a href="Ser5.aspx">Oral Surgery</a></li>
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
        <div>
        </div>
        <script src="bootstrap/js/bootstrap.bundle.min.js"></script>
    </form>
</body>
</html>

