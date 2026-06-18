<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="D5.aspx.cs" Inherits="PROJECT.D5" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dr. Priya Patel - SmileCare</title>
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
        <img src="9.jpg" class="img-fluid doctor-img" />
    </div>
    <div class="col-md-8">
        <h2 class="fw-bold">Dr. Priya Patel</h2>
        <h5 class="text-primary">Orthodontist</h5>
        <p><strong>Experience:</strong> 11+ Years</p>
        <p><strong>Education:</strong> MDS - Orthodontics, Bangalore University</p>
        <p><strong>Specialization:</strong> Braces, Clear Aligners, Retainers, Tooth Extraction</p>
        <p><strong>About:</strong> Dr. Priya Patel specializes in smile alignment treatments including
metal braces, ceramic braces, clear aligners and retainers.
She is dedicated to creating confident and perfectly aligned smiles.</p>

        <button class="btn btn-primary mt-3" type="button" data-bs-toggle="collapse" data-bs-target="#servicesSection">View Services</button>
    </div>
</div>

<div class="collapse service-cards" id="servicesSection">
    <h3 class="mb-4">Services by Dr. Priya Patel</h3>
    <div class="row g-4">

        <!-- Braces -->
        <div class="col-md-6">
            <div class="card service-card" data-bs-toggle="collapse" href="#service1">
                <div class="card-body"><h5>Braces Installation</h5><p>Correct teeth alignment using braces.</p></div>
            </div>
            <div class="collapse mt-2" id="service1">
                <div class="card card-body">
                    <h6>Benefits</h6><ul><li>Corrects misaligned teeth</li><li>Improves bite</li></ul>
                    <div class="do-dont mt-2"><strong>Do's:</strong><ul><li>Maintain hygiene</li></ul><strong>Don'ts:</strong><ul class="dont"><li>Eat sticky foods</li></ul></div>
                    <h6 class="mt-2">FAQ</h6><p><strong>Q:</strong> How long is treatment?<br /><strong>A:</strong> Usually 1-2 years.</p>
                    </div>
            </div>
        </div>

        <!-- Clear Aligners -->
        <div class="col-md-6">
            <div class="card service-card" data-bs-toggle="collapse" href="#service2">
                <div class="card-body"><h5>Clear Aligners</h5><p>Invisible teeth alignment solution.</p></div>
            </div>
            <div class="collapse mt-2" id="service2">
                <div class="card card-body">
                    <h6>Benefits</h6><ul><li>Removable and nearly invisible</li><li>Improves smile discreetly</li></ul>
                    <div class="do-dont mt-2"><strong>Do's:</strong><ul><li>Wear as prescribed</li></ul><strong>Don'ts:</strong><ul class="dont"><li>Skip wear hours</li></ul></div>
                    <h6 class="mt-2">FAQ</h6><p><strong>Q:</strong> Is it painful?<br /><strong>A:</strong> Mild discomfort initially.</p>
                </div>
            </div>
        </div>

        <!-- Retainers -->
        <div class="col-md-6">
            <div class="card service-card" data-bs-toggle="collapse" href="#service3">
                <div class="card-body"><h5>Retainers Fitting</h5><p>Maintain teeth alignment after braces.</p></div>
            </div>
            <div class="collapse mt-2" id="service3">
                <div class="card card-body">
                    <h6>Benefits</h6><ul><li>Keeps teeth aligned</li><li>Prevents relapse</li></ul>
                    <div class="do-dont mt-2"><strong>Do's:</strong><ul><li>Wear regularly</li></ul><strong>Don'ts:</strong><ul class="dont"><li>Skip nights</li></ul></div>
                    <h6 class="mt-2">FAQ</h6><p><strong>Q:</strong> How long to wear?<br /><strong>A:</strong> Usually nights or as instructed.</p>
                </div>
            </div>
        </div>

        <!-- Tooth Extraction -->
        <div class="col-md-6">
            <div class="card service-card" data-bs-toggle="collapse" href="#service4">
                <div class="card-body"><h5>Tooth Extraction</h5><p>Removal of problematic teeth safely.</p></div>
            </div>
            <div class="collapse mt-2" id="service4">
                <div class="card card-body">
                    <h6>Benefits</h6><ul><li>Relieves pain</li><li>Prevents infection</li></ul>
                    <div class="do-dont mt-2"><strong>Do's:</strong><ul><li>Follow post-care instructions</li></ul><strong>Don'ts:</strong><ul class="dont"><li>Eat hard foods initially</li></ul></div>
                    <h6 class="mt-2">FAQ</h6><p><strong>Q:</strong> How long to heal?<br /><strong>A:</strong> 1-2 weeks typically.</p>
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