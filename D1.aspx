<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="D1.aspx.cs" Inherits="PROJECT.D1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dr. Olivia Smith - SmileCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .doctor-img {
            border-radius: 15px;
            max-width: 300px;
        }
        .profile-card, .service-cards {
            background: #ffffff;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        .service-card {
            cursor: pointer;
            transition: transform 0.2s;
        }
        .service-card:hover {
            transform: translateY(-5px);
        }
        .do-dont ul {
            list-style-type: none;
            padding-left: 0;
        }
        .do-dont li::before {
            content: "✔ ";
            color: green;
        }
        .dont li::before {
            content: "✖ ";
            color: red;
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

    <!-- Doctor Info -->
    <div class="row align-items-center profile-card">
        <div class="col-md-4 text-center">
            <img src="6.jpg" class="img-fluid doctor-img" />
        </div>
        <div class="col-md-8">
            <h2 class="fw-bold">Dr. Olivia Smith</h2>
            <h5 class="text-primary">Chief Cosmetic Dentist</h5>

            <p><strong>Experience:</strong> 15+ Years</p>
            <p><strong>Education:</strong> DDS - Harvard University</p>
            <p><strong>Specialization:</strong> Cosmetic Dentistry, Teeth Whitening, Veneers, Gum Contouring</p>

            <p>
                <strong>About Doctor:</strong><br />
Dr. Olivia Smith is a highly experienced and dedicated dental professional specializing in cosmetic and restorative dentistry.
She is passionate about creating beautiful, healthy smiles using modern techniques and advanced dental technology.
Her patient-centered approach ensures comfort and personalized care for every individual.            </p>

            <!-- Services Button -->
            <button class="btn btn-primary mt-3" type="button" data-bs-toggle="collapse" data-bs-target="#servicesSection">
                View Services
            </button>
        </div>
    </div>

    <!-- Services Section -->
    <div class="collapse service-cards" id="servicesSection">
        <h3 class="mb-4">Services by Dr. Olivia Smith</h3>
        <div class="row g-4">

            <!-- Teeth Whitening -->
            <div class="col-md-6">
                <div class="card service-card" data-bs-toggle="collapse" href="#service1">
                    <div class="card-body">
                        <h5 class="card-title">Teeth Whitening</h5>
                        <p class="card-text">Brighten your smile safely and effectively.</p>
                    </div>
                </div>
                <div class="collapse mt-2" id="service1">
                    <div class="card card-body">
                        <h6>Benefits</h6>
                        <ul>
                            <li>Whiter and brighter smile</li>
                            <li>Boosts confidence</li>
                        </ul>
                        <div class="do-dont mt-2">
                            <strong>Do's:</strong>
                            <ul>
                                <li>Brush gently</li>
                                <li>Use recommended toothpaste</li>
                            </ul>
                            <strong>Don'ts:</strong>
                            <ul class="dont">
                                <li>Avoid coffee, tea, staining foods for 48 hrs</li>
                                <li>No smoking</li>
                            </ul>
                        </div>
                        <h6 class="mt-2">FAQ</h6>
                        <p><strong>Q:</strong> Is it painful? <br /><strong>A:</strong> Usually painless with mild sensitivity.</p>
                    </div>
                </div>
            </div>

            <!-- Veneers -->
            <div class="col-md-6">
                <div class="card service-card" data-bs-toggle="collapse" href="#service2">
                    <div class="card-body">
                        <h5 class="card-title">Veneers</h5>
                        <p class="card-text">Perfect teeth shape and color with porcelain veneers.</p>
                    </div>
                </div>
                <div class="collapse mt-2" id="service2">
                    <div class="card card-body">
                        <h6>Benefits</h6>
                        <ul>
                            <li>Improves shape, color, and alignment</li>
                            <li>Long-lasting results</li>
                        </ul>
                        <div class="do-dont mt-2">
                            <strong>Do's:</strong>
                            <ul>
                                <li>Maintain oral hygiene</li>
                            </ul>
                            <strong>Don'ts:</strong>
                            <ul class="dont">
                                <li>Bite hard foods directly</li>
                                <li>Avoid grinding teeth</li>
                            </ul>
                        </div>
                        <h6 class="mt-2">FAQ</h6>
                        <p><strong>Q:</strong> How long do veneers last?<br /><strong>A:</strong> 10-15 years with proper care.</p>
                    </div>
                </div>
            </div>

            <!-- Gum Contouring -->
            <div class="col-md-6">
                <div class="card service-card" data-bs-toggle="collapse" href="#service3">
                    <div class="card-body">
                        <h5 class="card-title">Gum Contouring</h5>
                        <p class="card-text">Enhance your smile by reshaping gums.</p>
                    </div>
                </div>
                <div class="collapse mt-2" id="service3">
                    <div class="card card-body">
                        <h6>Benefits</h6>
                        <ul>
                            <li>Corrects gummy smile</li>
                            <li>Improves aesthetics</li>
                        </ul>
                        <div class="do-dont mt-2">
                            <strong>Do's:</strong>
                            <ul>
                                <li>Maintain oral hygiene</li>
                                <li>Follow post-care instructions</li>
                            </ul>
                            <strong>Don'ts:</strong>
                            <ul class="dont">
                                <li>Avoid smoking</li>
                                <li>No hard/sticky foods initially</li>
                            </ul>
                        </div>
                        <h6 class="mt-2">FAQ</h6>
                        <p><strong>Q:</strong> Is it painful?<br /><strong>A:</strong> Mild discomfort, usually manageable.</p>
                    </div>
                </div>
            </div>

            <!-- Smile Makeover -->
            <div class="col-md-6">
                <div class="card service-card" data-bs-toggle="collapse" href="#service4">
                    <div class="card-body">
                        <h5 class="card-title">Smile Makeover</h5>
                        <p class="card-text">Complete cosmetic dental treatment for a confident smile.</p>
                    </div>
                </div>
                <div class="collapse mt-2" id="service4">
                    <div class="card card-body">
                        <h6>Benefits</h6>
                        <ul>
                            <li>Transforms overall smile</li>
                            <li>Boosts confidence</li>
                        </ul>
                        <div class="do-dont mt-2">
                            <strong>Do's:</strong>
                            <ul>
                                <li>Maintain oral hygiene</li>
                                <li>Follow dentist’s advice</li>
                            </ul>
                            <strong>Don'ts:</strong>
                            <ul class="dont">
                                <li>Avoid staining foods initially</li>
                                <li>Do not skip follow-up visits</li>
                            </ul>
                        </div>
                        <h6 class="mt-2">FAQ</h6>
                        <p><strong>Q:</strong> How long does a smile makeover take?<br /><strong>A:</strong> Usually 2-4 sessions depending on treatment.</p>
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