<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>RentEase | Rental Property Management</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Bootstrap -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background-color: #f8f9fa;
    }

    /* HERO */
    .hero {
      min-height: 90vh;
      background:
        linear-gradient(rgba(0,0,0,0.65), rgba(0,0,0,0.65)),
        url('https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=1600&q=80');
      background-size: cover;
      background-position: center;
      color: #fff;
      display: flex;
      align-items: center;
      text-align: center;
      padding: 40px 15px;
    }

    .hero h1 {
      font-size: 3.6rem;
      font-weight: 800;
    }

    .hero p {
      font-size: 1.2rem;
      max-width: 700px;
      margin: 20px auto;
      opacity: 0.95;
    }

    .btn-rounded {
      border-radius: 30px;
      padding: 12px 32px;
      font-weight: 600;
      transition: 0.3s;
    }

    .btn-rounded:hover {
      transform: translateY(-2px);
    }

    /* FEATURES */
    .feature-icon {
      font-size: 2.5rem;
      color: #0dcaf0;
    }

    footer {
      background: #212529;
      color: #ccc;
      padding: 15px 0;
      text-align: center;
      font-size: 0.9rem;
    }
  </style>
</head>

<body>

<!-- NAVBAR -->
<jsp:include page="navbar.jsp" />

<%
  String userEmail = (String) session.getAttribute("userEmail");
%>

<!-- HERO SECTION -->
<section class="hero">
  <div class="container">
    <h1>
      Welcome to <span class="text-info">RentEase</span>
    </h1>

    <p>
      A smart rental property management system that helps landlords list properties,
      tenants find homes, and rentals get managed effortlessly.
    </p>

    <div class="d-flex justify-content-center flex-wrap gap-3 mt-4">

      <% if (userEmail == null) { %>
        <a href="login.jsp" class="btn btn-primary btn-rounded">
          <i class="bi bi-box-arrow-in-right"></i> Get Started
        </a>
      <% } else { %>
        <a href="dashboard.jsp" class="btn btn-primary btn-rounded">
          <i class="bi bi-speedometer2"></i> Go to Dashboard
        </a>
      <% } %>

      <a href="<%= request.getContextPath() %>/properties"
         class="btn btn-outline-light btn-rounded">
        <i class="bi bi-house-door-fill"></i> Explore Listings
      </a>
    </div>
  </div>
</section>

<!-- FEATURES SECTION -->
<section class="py-5 bg-white">
  <div class="container">
    <div class="row text-center g-4">

      <div class="col-md-4">
        <i class="bi bi-building feature-icon"></i>
        <h5 class="mt-3">Property Listings</h5>
        <p class="text-muted">
          Landlords can add, manage and update rental properties easily.
        </p>
      </div>

      <div class="col-md-4">
        <i class="bi bi-people feature-icon"></i>
        <h5 class="mt-3">Tenant Friendly</h5>
        <p class="text-muted">
          Tenants can browse properties, view amenities and contact owners.
        </p>
      </div>

      <div class="col-md-4">
        <i class="bi bi-shield-check feature-icon"></i>
        <h5 class="mt-3">Secure System</h5>
        <p class="text-muted">
          Role-based login system with secure session handling.
        </p>
      </div>

    </div>
  </div>
</section>

<!-- FOOTER -->
<footer>
  <div class="container">
    © 2025 <strong>RentEase</strong> | Final Year Project – Rental Property Management System
  </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
