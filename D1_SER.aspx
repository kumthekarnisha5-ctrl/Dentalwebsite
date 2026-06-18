<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="D1_SER.aspx.cs" Inherits="PROJECT.D1_SER" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dr. Olivia Smith - Cosmetic Dentistry Services | SmileCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .doctor-img {
            border-radius: 15px;
            max-width: 300px;
        }
        .service-section {
            background: #ffffff;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        .do-dont {
            margin-top: 15px;
        }
        .do-dont ul {
            list-style-type: disc;
            padding-left: 20px;
        }
        .faq {
            margin-top: 20px;
        }
        .faq h6 {
            font-weight: bold;
        }
    </style>
</head>

<body>
<form runat="server">

<div class="container py-5">

    <!-- Back Button -->
    <a href="DOCTORS.aspx" class="btn btn-secondary mb-4">← Back to Doctors</a>

    <div class="row align-items-center service-section">

        <div class="col-md-4 text-center">
            <img src="WIN_20260307_12_25_56_Pro.jpg" class="img-fluid doctor-img" />
        </div>

        <div class="col-md-8">
            <h2 class="fw-bold">Dr. Olivia Smith</h2>
            <h5 class="text-primary">Chief Cosmetic Dentist</h5>
            <p><strong>Specialization:</strong> Cosmetic Dentistry, Teeth Whitening, Veneers, Gum Contouring</p>

            <h4 class="mt-3">Services Offered</h4>
            <ul>
                <li>In-office Teeth Whitening</li>
                <li>Veneers</li>
                <li>Gum Contouring</li>
                <li>Smile Makeovers</li>
            </ul>

            <h4 class="mt-3">Step-by-Step Procedure</h4>
            <ol>
                <li>Consultation and smile assessment</li>
                <li>Preparation and cleaning</li>
                <li>Treatment application (whitening/veneers/gum contouring)</li>
                <li>Post-treatment check and aftercare instructions</li>
            </ol>

            <h4 class="mt-3">Benefits</h4>
            <ul>
                <li>Enhances smile aesthetics and confidence</li>
                <li>Improves oral health and appearance</li>
                <li>Long-lasting results with proper care</li>
            </ul>

            <div class="do-dont">
                <h5>Do's After Treatment</h5>
                <ul>
                    <li>Brush gently and regularly</li>
                    <li>Use recommended toothpaste/mouthwash</li>
                    <li>Follow-up visit after 2 weeks</li>
                </ul>

                <h5>Don'ts After Treatment</h5>
                <ul>
                    <li>Avoid coffee, tea, or staining foods for 48 hours</li>
                    <li>Do not smoke</li>
                    <li>Avoid excessive force on treated teeth</li>
                </ul>
            </div>

            <div class="faq">
                <h4>FAQ</h4>
                <h6>Q: Is the treatment painful?</h6>
                <p>A: Most procedures are painless, some may cause mild sensitivity.</p>

                <h6>Q: How long will the results last?</h6>
                <p>A: With proper care, results can last for several months to years.</p>

                <h6>Q: How many sessions are required?</h6>
                <p>A: Usually 1-2 sessions are enough for most cosmetic treatments.</p>
            </div>

            <a href="BOOKING.aspx?doctor=1" class="btn btn-primary mt-3">
                Book Appointment with Dr. Olivia
            </a>

        </div>

    </div>

</div>

<script src="bootstrap/js/bootstrap.bundle.min.js"></script>
</form>
</body>
</html>
