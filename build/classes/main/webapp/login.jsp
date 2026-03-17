<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<title>Login | RentEase</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

<style>
body{
  min-height:100vh;
  background:
    linear-gradient(120deg, rgba(0,0,0,.55), rgba(0,0,0,.35)),
    url("https://images.unsplash.com/photo-1512917774080-9991f1c4c750")
    center/cover no-repeat;
  font-family:'Segoe UI',system-ui,sans-serif;
  display:flex;
  align-items:center;
  justify-content:center;
}
.login-card{
  width:100%;
  max-width:420px;
  background:#ffffff;
  border-radius:14px;
  padding:34px 32px;
  box-shadow:0 30px 70px rgba(0,0,0,.35);
}
.login-title{font-weight:800}
.login-sub{font-size:.95rem;color:#6b7280}
.form-label{font-weight:600;font-size:.85rem;color:#374151}
.form-control{
  border-radius:8px;
  padding:10px 12px;
  border:1px solid #d1d5db;
}
.form-control:focus{
  border-color:#22c55e;
  box-shadow:0 0 0 .12rem rgba(34,197,94,.18);
}
.btn-login{
  border-radius:8px;
  padding:11px;
  font-weight:700;
}
.register-link{font-weight:600;text-decoration:none}
.register-link:hover{text-decoration:underline}
</style>
</head>

<body>

<div class="login-card">

  <div class="text-center mb-3">
    <i class="bi bi-house-heart-fill text-success fs-2"></i>
    <h4 class="login-title mt-2">Welcome Back</h4>
    <p class="login-sub mb-2">
      Login to continue with <strong>RentEase</strong>
    </p>
  </div>

  <% String err = request.getParameter("error"); %>

  <% if ("invalid".equals(err)) { %>
    <div class="alert alert-danger text-center small">
      Invalid email or password.
    </div>
  <% } else if ("missing".equals(err)) { %>
    <div class="alert alert-warning text-center small">
      Please enter email and password.
    </div>
  <% } else if ("registered".equals(request.getParameter("registered"))) { %>
    <div class="alert alert-success text-center small">
      Registration successful. Please login.
    </div>
  <% } %>

  <!-- ✅ FIXED LOGIN FORM -->
  <form action="<%= request.getContextPath() %>/login" method="post">

    <div class="mb-3">
      <label class="form-label">Email</label>
      <input type="email"
             name="email"
             class="form-control"
             placeholder="you@example.com"
             required>
    </div>

    <div class="mb-4">
      <label class="form-label">Password</label>
      <input type="password"
             name="password"
             class="form-control"
             placeholder="Enter your password"
             required>
    </div>

    <button type="submit" class="btn btn-success btn-login w-100">
      <i class="bi bi-box-arrow-in-right"></i> Login
    </button>

  </form>

  <div class="text-center mt-4">
    <span class="text-muted small">Don’t have an account?</span><br>
    <a href="register.jsp" class="register-link">Create one here</a>
  </div>

  <div class="text-center mt-2">
    <small class="text-muted">
      You’ll be redirected based on your role
    </small>
  </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
