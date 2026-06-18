<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DIETARY.aspx.cs" Inherits="PROJECT.DIETARY" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dental Services - SmileCare</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        #subServices { margin-top: 30px; }
    </style>
</head>
<body>
<form runat="server">

<div class="container py-5">
    <h2 class="fw-bold mb-4 text-center">Our Dental Services</h2>

    <!-- Dropdown -->
    <div class="mb-4">
        <label for="serviceSelect" class="form-label">Select a Service:</label>
        <select class="form-select" id="serviceSelect" onchange="showSubServices()">
            <option value="">-- Choose Service --</option>
            <option value="preventive">Preventive & Diagnostic</option>
            <option value="restorative">Restorative Services</option>
            <option value="cosmetic">Cosmetic Dentistry</option>
            <option value="ortho">Orthodontics</option>
            <option value="surgery">Oral Surgery</option>
            <option value="emergency">Emergency & Specialized</option>
        </select>
    </div>

    <!-- Sub-services cards container -->
    <div class="row g-4" id="subServices">
        <!-- Cards will appear here -->
    </div>
</div>

<script src="bootstrap/js/bootstrap.bundle.min.js"></script>
<script>
    // Simple mapping of main services to sub-services
    const subServicesMap = {
        preventive: ["Routine Dental Checkup", "Professional Teeth Cleaning", "Fluoride Treatment", "Dental Sealants", "Oral Hygiene Education"],
        restorative: ["Dental Fillings", "Root Canal Treatment", "Crowns", "Bridges", "Dental Implants", "Dentures", "Scaling & Root Planing", "Bonding"],
        cosmetic: ["Teeth Whitening", "Veneers", "Gum Contouring/Reshaping", "Tooth Jewelry"],
        ortho: ["Braces", "Clear Aligners", "Retainers"],
        surgery: ["Tooth Extraction", "Bone Grafting", "TMJ Treatment"],
        emergency: ["Emergency Dental Visits", "Sedation Dentistry", "Pediatric Dentistry"]
    };

    function showSubServices() {
        const container = document.getElementById('subServices');
        const selected = document.getElementById('serviceSelect').value;

        container.innerHTML = ''; // clear previous cards

        if (!selected) return;

        subServicesMap[selected].forEach(service => {
            const col = document.createElement('div');
            col.className = 'col-md-4';
            col.innerHTML = `
                <div class="card shadow-sm text-center">
                    <div class="card-body">
                        <h6>${service}</h6>
                        <button class="btn btn-primary mt-2">View Dietary Plan</button>
                    </div>
                </div>`;
            container.appendChild(col);
        });
    }
</script>

</form>
</body>
</html>