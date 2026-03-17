<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page session="true" %>

<%
    String email = (String) session.getAttribute("userEmail");
    String role  = (String) session.getAttribute("role");

    if (email == null || !"landlord".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add Property | RentEase</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate"/>
<meta http-equiv="Pragma" content="no-cache"/>
<meta http-equiv="Expires" content="0"/>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

<style>
/* ===== PAGE BG ===== */
body{
  background:
    linear-gradient(rgba(0,0,0,.55),rgba(0,0,0,.55)),
    url("https://images.unsplash.com/photo-1560448204-e02f11c3d0e2") center/cover fixed;
  font-family:'Segoe UI',system-ui,sans-serif;
}

/* ===== GLASS FORM CARD ===== */
.form-card{
  background:rgba(255,255,255,.95);
  backdrop-filter:blur(18px);
  border-radius:26px;
  box-shadow:0 30px 60px rgba(0,0,0,.35);
}

/* ===== TITLES ===== */
.section-title{
  font-weight:700;
  margin-bottom:12px;
}

/* ===== INPUTS ===== */
.form-control,
.form-select{
  border-radius:14px;
  padding:12px;
}
.form-control:focus,
.form-select:focus{
  box-shadow:none;
  border-color:#22c55e;
}

/* ===== IMAGE PREVIEW ===== */
.preview-img{
  width:100%;
  height:200px;
  object-fit:cover;
  border-radius:16px;
  box-shadow:0 8px 20px rgba(0,0,0,.15);
}

/* ===== AMENITIES ===== */
.amenity-box{
  border-radius:18px;
  background:#f8fafc;
  padding:20px;
}
.form-check{
  margin-bottom:12px;
}

/* ===== SUBMIT ===== */
.submit-btn{
  font-size:1.1rem;
  padding:14px;
  border-radius:18px;
}
</style>
</head>

<body>

<jsp:include page="navbar.jsp" />

<div class="container my-5">

<div class="form-card p-4 p-md-5">

<h3 class="text-center fw-bold mb-4">
  <i class="bi bi-house-add text-success"></i> Add New Property
</h3>

<form action="<%= request.getContextPath() %>/AddPropertyServlet"
      method="post"
      enctype="multipart/form-data">

<!-- BASIC DETAILS -->
<h5 class="section-title">Basic Details</h5>

<div class="row g-3">
  <div class="col-md-6">
    <label class="form-label fw-semibold">Property Title</label>
    <input type="text" class="form-control"
           name="title"
           placeholder="e.g. 2BHK in Andheri East"
           required>
  </div>

  <div class="col-md-6">
    <label class="form-label fw-semibold">Monthly Rent (₹)</label>
    <input type="number" class="form-control"
           name="price"
           placeholder="e.g. 25000"
           required>
  </div>
</div>

<div class="row g-3 mt-1">
  <div class="col-md-6">
    <label class="form-label fw-semibold">Location</label>
    <input type="text" class="form-control"
           name="location"
           placeholder="City / Area"
           required>
  </div>

  <div class="col-md-6">
    <label class="form-label fw-semibold">Property Type</label>
    <select name="type" class="form-select" required>
      <option value="">Select Type</option>
      <option>1RK</option>
      <option>1BHK</option>
      <option>2BHK</option>
      <option>3BHK</option>
      <option>Studio</option>
      <option>Independent House</option>
     
    </select>
  </div>
</div>

<div class="mt-3">
  <label class="form-label fw-semibold">Description</label>
  <textarea class="form-control"
            name="description"
            rows="3"
            placeholder="Brief description about the property"></textarea>
</div>

<hr class="my-4">

<!-- IMAGES -->
<h5 class="section-title">Property Images</h5>

<input class="form-control"
       type="file"
       name="images"
       accept="image/*"
       multiple
       required
       onchange="previewImages(event)">

<small class="text-muted">
  Upload clear images (JPG/PNG). Multiple images allowed.
</small>

<div class="row mt-3" id="imagePreview"></div>

<hr class="my-4">

<!-- AMENITIES -->
<h5 class="section-title">Amenities</h5>

<div class="row amenity-box">

  <div class="col-md-4 form-check">
    <input class="form-check-input" type="checkbox" name="amenities[]" value="WiFi">
    <label class="form-check-label">WiFi</label>
  </div>

  <div class="col-md-4 form-check">
    <input class="form-check-input" type="checkbox" name="amenities[]" value="Parking">
    <label class="form-check-label">Parking</label>
  </div>

  <div class="col-md-4 form-check">
    <input class="form-check-input" type="checkbox" name="amenities[]" value="Lift">
    <label class="form-check-label">Lift</label>
  </div>

  <div class="col-md-4 form-check">
    <input class="form-check-input" type="checkbox" name="amenities[]" value="Power Backup">
    <label class="form-check-label">Power Backup</label>
  </div>

  <div class="col-md-4 form-check">
    <input class="form-check-input" type="checkbox" name="amenities[]" value="Security">
    <label class="form-check-label">Security</label>
  </div>

  <div class="col-md-4 form-check">
    <input class="form-check-input" type="checkbox" name="amenities[]" value="Gym">
    <label class="form-check-label">Gym</label>
  </div>

</div>

<button type="submit" class="btn btn-success submit-btn w-100 mt-4">
  <i class="bi bi-cloud-arrow-up"></i> Submit Property
</button>

</form>

</div>
</div>

<script>
function previewImages(event){
  const preview=document.getElementById("imagePreview");
  preview.innerHTML="";
  Array.from(event.target.files).forEach(file=>{
    const col=document.createElement("div");
    col.className="col-md-4 mb-3";

    const img=document.createElement("img");
    img.src=URL.createObjectURL(file);
    img.className="preview-img";

    col.appendChild(img);
    preview.appendChild(col);
  });
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
