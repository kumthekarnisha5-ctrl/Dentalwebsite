<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="S2.aspx.cs" Inherits="PROJECT.S2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta charset="UTF-8" />
    <title></title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

  <!-- Bootstrap CSS -->
  <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet" />

  <style>
  .service-card {
  border-radius: 12px;
  transition: transform 0.3s ease;
}

.service-card:hover {
  transform: translateY(-5px);
}

.icon {
  font-size: 40px;
  color: #0d6efd;
}

.arrow-btn {
  font-size: 32px;
  color: #0d6efd;
  text-decoration: none;
}

.arrow-btn:hover {
  color: #084298;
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
<body style="background-image:url('2.jpg'); background-size:cover; background-position:center; background-repeat:no-repeat;">
    <form id="form1" runat="server">
       <!-- ===== NAVBAR ===== -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand fw-bold" href="HOME.aspx">SmileCare</a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
      <ul class="navbar-nav">
        <li class="nav-item"><a class="nav-link" href="HOME.aspx">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="ABOUT.aspx">About</a></li>
        <li class="nav-item"><a class="nav-link active" href="SERVICES.aspx">Services</a></li>
        <li class="nav-item"><a class="nav-link" href="BOOKING.aspx">Book Appointment</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- ===== HEADER ===== -->
<header class="text-black text-center py-5">
  <div class="container">
    <h1 class="display-5 fw-bold">SmileCare Dental Clinic</h1>
    <p class="lead fw-bold">Book your appointment and explore our dental services</p>
  </div>
</header>

<!-- ===== SERVICES ===== -->
 <main class="container py-3">
  <h4 class="text-primary mb-4">Restorative Services</h4>

  <!-- WHITE BOX -->
  <div class="bg-white p-4 rounded shadow">
    <div class="row align-items-center">

      <!-- LEFT ARROW -->
      <div class="col-lg-1 d-none d-lg-flex justify-content-center">
        <a href="S1.aspx" class="arrow-btn">
          <i class="bi bi-arrow-left"></i>
        </a>
      </div>

      <!-- CARDS AREA -->
      <div class="col-lg-10">
        <div class="row g-3 justify-content-center">

          <!-- Card 1 -->
          <div class="col-md-6 col-lg-3">
            <div class="card text-center h-100 shadow-sm service-card">
              <div class="card-body">
                <i class="bi bi-clipboard2-pulse icon"></i>
                <h5 class="mt-3">Root Canal Treatment</h5>
                <p>Removes infected pulp to save damaged teeth.</p>
              </div>
            </div>
          </div>

          <!-- Card 2 -->
          <div class="col-md-6 col-lg-3">
            <div class="card text-center h-100 shadow-sm service-card">
              <div class="card-body">
                <i class="bi bi-brush icon"></i>
                <h5 class="mt-3">Dental Crowns</h5>
                <p>Restores damaged teeth.</p>
              </div>
            </div>
          </div>

          <!-- Card 3 -->
          <div class="col-md-6 col-lg-3">
            <div class="card text-center h-100 shadow-sm service-card">
              <div class="card-body">
                <i class="bi bi-camera-reels icon"></i>
                <h5 class="mt-3">Dental Implants</h5>
                <p>Permanent tooth replacement.</p>
              </div>
            </div>
          </div>

          <!-- Card 4 -->
          <div class="col-md-6 col-lg-3">
            <div class="card text-center h-100 shadow-sm service-card">
              <div class="card-body">
                <i class="bi bi-shield-check icon"></i>
                <h5 class="mt-3">Dentures</h5>
                <p>Full or partial removable teeth replacement.</p>
              </div>
            </div>
          </div>

          <!-- Card 5 -->
          <div class="col-md-6 col-lg-3">
            <div class="card text-center h-100 shadow-sm service-card">
              <div class="card-body">
                <i class="bi bi-shield-plus icon"></i>
                <h5 class="mt-3">Dental Fillings</h5>
                <p>Repairing cavities with durable fillings.</p>
              </div>
            </div>
          </div>

          <!-- Card 6 -->
          <div class="col-md-6 col-lg-3">
            <div class="card text-center h-100 shadow-sm service-card">
              <div class="card-body">
                <i class="bi bi-book icon"></i>
                <h5 class="mt-3">Dental Bridges</h5>
                <p>Replacing missing teeth securely.</p>
              </div>
            </div>
          </div>

            <!-- Card 7 -->
<div class="col-md-6 col-lg-3">
  <div class="card text-center h-100 shadow-sm service-card">
    <div class="card-body">
      <i class="bi bi-book icon"></i>
      <h5 class="mt-3">Scaling & Root Planing</h5>
      <p>Deep cleaning to treat gum disease.</p>
    </div>
  </div>
</div>

            <!-- Card 8 -->
<div class="col-md-6 col-lg-3">
  <div class="card text-center h-100 shadow-sm service-card">
    <div class="card-body">
      <i class="bi bi-book icon"></i>
      <h5 class="mt-3">Dental Bonding</h5>
      <p>Fixing chips and small gaps.</p>
    </div>
  </div>
</div>

        </div>
      </div>

      <!-- RIGHT ARROW -->
      <div class="col-lg-1 d-none d-lg-flex justify-content-center">
        <a href="S3.aspx" class="arrow-btn">
          <i class="bi bi-arrow-right"></i>
        </a>
      </div>

    </div>
  </div>
</main>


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
  <p class="mb-0">&copy; 2026 SmileCare Dental Clinic. All rights reserved.</p>
</footer>
    </form>
    <script src="bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>

