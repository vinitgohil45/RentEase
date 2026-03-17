<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<title>Register | RentEase</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

<style>
/* ===== HARD RESET (CRITICAL) ===== */
html, body{
  height:100%;
  margin:0;
  overflow:hidden; /* 🔥 removes broken scroll */
}

/* ===== BACKGROUND ===== */
body{
  background:
    linear-gradient(120deg, rgba(0,0,0,.55), rgba(0,0,0,.35)),
    url("https://images.unsplash.com/photo-1512917774080-9991f1c4c750") center/cover no-repeat;
  font-family:'Segoe UI',system-ui,sans-serif;
  display:flex;
  align-items:center;
  justify-content:center;
}

/* ===== CARD ===== */
.register-card{
  width:100%;
  max-width:460px;
  background:#ffffff;
  border-radius:14px;
  padding:32px 30px;
  box-shadow:0 30px 70px rgba(0,0,0,.35);
  
  /* 🔥 only card scrolls if needed */
  max-height:calc(100vh - 40px);
  overflow-y:auto;
}

/* ===== HEADINGS ===== */
.register-title{
  font-weight:800;
  letter-spacing:-.4px;
}

.register-sub{
  font-size:.95rem;
  color:#6b7280;
}

/* ===== INPUTS ===== */
.form-label{
  font-weight:600;
  font-size:.85rem;
  color:#374151;
}

.form-control,
.form-select{
  border-radius:8px;
  padding:10px 12px;
  border:1px solid #d1d5db;
  font-size:.95rem;
}

.form-control:focus,
.form-select:focus{
  border-color:#22c55e;
  box-shadow:0 0 0 .12rem rgba(34,197,94,.18);
}

/* ===== ROLE MESSAGE ===== */
.role-msg{
  display:none;
  text-align:center;
  font-weight:600;
  padding:8px 12px;
  border-radius:8px;
  margin:12px 0 16px;
  font-size:.9rem;
  animation:fadeSlide .35s ease;
}

.role-tenant{
  background:#ecfdf5;
  color:#166534;
}

.role-landlord{
  background:#fff7ed;
  color:#9a3412;
}

@keyframes fadeSlide{
  from{opacity:0; transform:translateY(4px)}
  to{opacity:1; transform:translateY(0)}
}

/* ===== BUTTON ===== */
.btn-register{
  border-radius:8px;
  padding:11px;
  font-weight:700;
  font-size:.95rem;
}

/* ===== FOOTER LINK ===== */
.login-link{
  font-weight:600;
  text-decoration:none;
}
.login-link:hover{text-decoration:underline}

/* ===== MOBILE SAFETY ===== */
@media (max-height:700px){
  .register-card{
    margin:20px;
  }
}
</style>
</head>

<body>

<div class="register-card">

  <div class="text-center mb-3">
    <i class="bi bi-house-heart-fill text-success fs-2"></i>
    <h4 class="register-title mt-2">Create Your Account</h4>
    <p class="register-sub mb-2">
      Join <strong>RentEase</strong> and get started in seconds
    </p>
  </div>

  <!-- ROLE MESSAGE -->
  <div id="tenantMsg" class="role-msg role-tenant">
    👋 Tenant mode — find your next home easily
  </div>

  <div id="landlordMsg" class="role-msg role-landlord">
    🏠 Landlord mode — manage & rent your properties
  </div>

  <form action="RegisterServlet" method="post">

    <div class="mb-3">
      <label class="form-label">Full Name</label>
      <input type="text" name="fullname" class="form-control" placeholder="John Doe" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Email</label>
      <input type="email" name="email" class="form-control" placeholder="you@example.com" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Phone</label>
      <input type="text" name="phone" class="form-control" placeholder="Optional">
    </div>

    <div class="mb-3">
      <label class="form-label">Password</label>
      <input type="password" name="password" class="form-control" placeholder="Create a strong password" required>
    </div>

    <div class="mb-4">
      <label class="form-label">Role</label>
      <select name="role" class="form-select" required onchange="showRoleMsg(this.value)">
        <option value="">Select Role</option>
        <option value="tenant">Tenant</option>
        <option value="landlord">Landlord</option>
      </select>
    </div>

    <button class="btn btn-success btn-register w-100">
      <i class="bi bi-person-plus"></i> Create Account
    </button>

  </form>

  <div class="text-center mt-4">
    <span class="text-muted small">Already have an account?</span><br>
    <a href="login.jsp" class="login-link">Login here</a>
  </div>

</div>

<script>
const tenantMsg = document.getElementById("tenantMsg");
const landlordMsg = document.getElementById("landlordMsg");

function showRoleMsg(role){
  tenantMsg.style.display="none";
  landlordMsg.style.display="none";

  if(role==="tenant") tenantMsg.style.display="block";
  if(role==="landlord") landlordMsg.style.display="block";
}
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
