<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="D4.aspx.cs" Inherits="PROJECT.D4" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dr. Kunal Mehta - SmileCare</title>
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
        <img src="10.jpeg" class="img-fluid doctor-img" />
    </div>
    <div class="col-md-8">
        <h2 class="fw-bold">Dr. Kunal Mehta</h2>
        <h5 class="text-primary">Implant & Endodontic Specialist</h5>
        <p><strong>Experience:</strong> 14+ Years</p>
        <p><strong>Education:</strong> MDS - Endodontics, Gujarat University</p>
        <p><strong>Specialization:</strong> Root Canal, Dental Implants, Oral Surgery</p>
        <p><strong>About:</strong> Dr. Kunal Mehta is an expert in advanced root canal treatments, dental implants,
wisdom tooth extractions and bone grafting procedures.
He ensures precision-based surgical care with modern dental techniques.</p>

        <button class="btn btn-primary mt-3" type="button" data-bs-toggle="collapse" data-bs-target="#servicesSection">View Services</button>
    </div>
</div>

<div class="collapse service-cards" id="servicesSection">
    <h3 class="mb-4">Services by Dr. Kunal Mehta</h3>
    <div class="row g-4">

        <!-- Root Canal -->
        <div class="col-md-6">
            <div class="card service-card" data-bs-toggle="collapse" href="#service1">
                <div class="card-body"><h5>Root Canal Treatment</h5><p>Save infected teeth and eliminate pain.</p></div>
            </div>
            <div class="collapse mt-2" id="service1">
                <div class="card card-body">
                    <h6>Benefits</h6><ul><li>Relieves pain</li><li>Saves natural tooth</li></ul>
                    <div class="do-dont mt-2"><strong>Do's:</strong><ul><li>Follow post-procedure care</li></ul><strong>Don'ts:</strong><ul class="dont"><li>Chew hard foods initially</li></ul></div>
                    <h6 class="mt-2">FAQ</h6><p><strong>Q:</strong> Is the procedure painful?<br /><strong>A:</strong> Local anesthesia ensures a painless experience.</p>
                </div>
            </div>
        </div>

        <!-- Dental Implants -->
        <div class="col-md-6">
            <div class="card service-card" data-bs-toggle="collapse" href="#service2">
                <div class="card-body"><h5>Dental Implants</h5><p>Replace missing teeth with durable implants.</p></div>
            </div>
            <div class="collapse mt-2" id="service2">
                <div class="card card-body">
                    <h6>Benefits</h6><ul><li>Restores smile & function</li><li>Long-lasting solution</li></ul>
                    <div class="do-dont mt-2"><strong>Do's:</strong><ul><li>Maintain oral hygiene</li></ul><strong>Don'ts:</strong><ul class="dont"><li>Skip follow-ups</li></ul></div>
                    <h6 class="mt-2">FAQ</h6><p><strong>Q:</strong> How long does an implant last?<br /><strong>A:</strong> Typically 15-20 years with proper care.</p>
                </div>
            </div>
        </div>

        <!-- Oral Surgery -->
        <div class="col-md-6">
            <div class="card service-card" data-bs-toggle="collapse" href="#service3">
                <div class="card-body"><h5>Oral Surgery</h5><p>Wisdom tooth extraction and bone grafting.</p></div>
            </div>
            <div class="collapse mt-2" id="service3">
                <div class="card card-body">
                    <h6>Benefits</h6><ul><li>Removes problematic teeth</li><li>Prevents infection</li></ul>
                    <div class="do-dont mt-2"><strong>Do's:</strong><ul><li>Follow post-op instructions</li></ul><strong>Don'ts:</strong><ul class="dont"><li>Eat hard or sticky foods initially</li></ul></div>
                    <h6 class="mt-2">FAQ</h6><p><strong>Q:</strong> How long is recovery?<br /><strong>A:</strong> Usually 1-2 weeks depending on procedure.</p>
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