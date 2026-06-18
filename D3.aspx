<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="D3.aspx.cs" Inherits="PROJECT.D3" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dr. Santa Maria - SmileCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .doctor-img { border-radius: 15px; max-width: 300px; }
        .profile-card, .service-cards { background: #fff; padding:30px; border-radius:20px; box-shadow:0 10px 30px rgba(0,0,0,0.1); margin-bottom:30px; }
        .service-card { cursor:pointer; transition: transform 0.2s; }
        .service-card:hover { transform: translateY(-5px); }
        .do-dont ul { list-style-type:none; padding-left:0; }
        .do-dont li::before { content: "✔ "; color: green; }
        .dont li::before { content: "✖ "; color:red; }
        .faq h6 { font-weight:bold; }
    </style>
</head>

<body>
<form runat="server">
<div class="container py-5">

<a href="DOCTORS.aspx" class="btn btn-secondary mb-4">← Back to Doctors</a>

<div class="row align-items-center profile-card">
    <div class="col-md-4 text-center">
        <img src="4.jpg" class="img-fluid doctor-img" />
    </div>
    <div class="col-md-8">
        <h2 class="fw-bold">Dr. Santa Maria</h2>
        <h5 class="text-primary">Pediatric Dentist</h5>
        <p><strong>Experience:</strong> 10+ Years</p>
        <p><strong>Education:</strong> BDS, MDS - Pediatric Dentistry</p>
        <p><strong>Specialization:</strong> Children’s dental care, Fluoride Treatment, Sealants</p>
        <p><strong>About:</strong> Dr. Santa Maria focuses on preventive and general dentistry including routine
checkups, fluoride treatment, dental sealants and oral hygiene education.
She ensures early diagnosis and comfortable dental care for all patients.</p>

        <button class="btn btn-primary mt-3" type="button" data-bs-toggle="collapse" data-bs-target="#servicesSection">View Services</button>
    </div>
</div>

<div class="collapse service-cards" id="servicesSection">
    <h3 class="mb-4">Services by Dr. Santa Maria</h3>
    <div class="row g-4">

        <!-- Pediatric Dentistry -->
        <div class="col-md-6">
            <div class="card service-card" data-bs-toggle="collapse" href="#service1">
                <div class="card-body"><h5>Pediatric Dentistry</h5><p>Specialized dental care for children.</p></div>
            </div>
            <div class="collapse mt-2" id="service1">
                <div class="card card-body">
                    <h6>Benefits</h6><ul><li>Healthy oral development</li><li>Prevents future issues</li></ul>
                    <div class="do-dont mt-2"><strong>Do's:</strong><ul><li>Brush regularly</li></ul><strong>Don'ts:</strong><ul class="dont"><li>Excess sugary foods</li></ul></div>
                    <h6 class="mt-2">FAQ</h6><p><strong>Q:</strong> How often should children visit?<br /><strong>A:</strong> Every 6 months.</p>
                </div>
            </div>
        </div>

        <!-- Fluoride Treatment -->
        <div class="col-md-6">
            <div class="card service-card" data-bs-toggle="collapse" href="#service2">
                <div class="card-body"><h5>Fluoride Treatment</h5><p>Protects teeth from cavities.</p></div>
            </div>
            <div class="collapse mt-2" id="service2">
                <div class="card card-body">
                    <h6>Benefits</h6><ul><li>Strengthens enamel</li><li>Prevents decay</li></ul>
                    <div class="do-dont mt-2"><strong>Do's:</strong><ul><li>Follow dentist's advice</li></ul><strong>Don'ts:</strong><ul class="dont"><li>Excess sugary drinks</li></ul></div>
                    <h6 class="mt-2">FAQ</h6><p><strong>Q:</strong> Is it safe for kids?<br /><strong>A:</strong> Yes, highly recommended by pediatric dentists.</p>
                </div>
            </div>
        </div>

        <!-- Dental Sealants -->
        <div class="col-md-6">
            <div class="card service-card" data-bs-toggle="collapse" href="#service3">
                <div class="card-body"><h5>Dental Sealants</h5><p>Preventive coating for children’s teeth.</p></div>
            </div>
            <div class="collapse mt-2" id="service3">
                <div class="card card-body">
                    <h6>Benefits</h6><ul><li>Protects molars from cavities</li><li>Durable coating</li></ul>
                    <div class="do-dont mt-2"><strong>Do's:</strong><ul><li>Regular checkups</li></ul><strong>Don'ts:</strong><ul class="dont"><li>Chew hard objects</li></ul></div>
                    <h6 class="mt-2">FAQ</h6><p><strong>Q:</strong> Does it hurt?<br /><strong>A:</strong> No, painless procedure.</p>
                </div>
            </div>
        </div>

    </div>
</div>

</div>
<script src="bootstrap/js/bootstrap.bundle.min.js"></script>
</form>
</body>
</html>