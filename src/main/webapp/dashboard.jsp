<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page session="true" %>

<%
    String userEmail = (String) session.getAttribute("userEmail");
    String role = (String) session.getAttribute("role");

    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // From servlet (safe if null)
    Integer approvedBookingId = (Integer) request.getAttribute("approvedBookingId");
    Boolean moveInCompleted = (Boolean) request.getAttribute("moveInCompleted");
%>

<!DOCTYPE html>
<html>
<head>
<title>Dashboard | RentEase</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
body{
  min-height:100vh;
  margin:0;
  background:linear-gradient(135deg,#020617,#0f172a,#020617);
  font-family:'Segoe UI',system-ui,sans-serif;
}
.dashboard-shell{
  max-width:1200px;
  margin:110px auto 60px;
  padding:40px;
  background:rgba(255,255,255,.95);
  border-radius:28px;
  box-shadow:0 40px 90px rgba(0,0,0,.45);
}
.dashboard-header h2{font-weight:800}
.dashboard-header p{color:#64748b;margin-bottom:30px}
.dash-card{
  background:#fff;
  border-radius:22px;
  padding:26px;
  height:100%;
  border:none;
  box-shadow:0 18px 40px rgba(0,0,0,.12);
  transition:.25s ease;
}
.dash-card:hover{
  transform:translateY(-6px);
  box-shadow:0 30px 70px rgba(0,0,0,.2);
}
.dash-icon{
  width:58px;height:58px;border-radius:16px;
  display:flex;align-items:center;justify-content:center;
  font-size:1.7rem;margin-bottom:16px;
}
.icon-blue{background:#e0f2fe;color:#0369a1}
.icon-green{background:#dcfce7;color:#166534}
.icon-orange{background:#ffedd5;color:#9a3412}
.icon-red{background:#fee2e2;color:#991b1b}
.dash-btn{border-radius:14px;font-weight:600}
.tenant-hero{
  background:linear-gradient(135deg,#2563eb,#1d4ed8);
  color:#fff;border-radius:22px;padding:30px;
  box-shadow:0 25px 60px rgba(29,78,216,.45);
}
</style>
</head>

<body>

<jsp:include page="navbar.jsp"/>

<div class="dashboard-shell">

<div class="dashboard-header">
  <h2>Dashboard</h2>
  <p>Welcome back, <strong><%= userEmail %></strong></p>
</div>

<!-- ================= LANDLORD DASHBOARD ================= -->
<% if ("landlord".equalsIgnoreCase(role)) { %>

<div class="row g-4">

  <!-- My Listings -->
  <div class="col-md-4">
    <div class="dash-card">
      <div class="dash-icon icon-blue"><i class="bi bi-building"></i></div>
      <h5>My Listings</h5>
      <p class="text-muted">Manage your properties</p>
      <a href="myListings" class="btn btn-outline-primary dash-btn w-100">
        View Listings
      </a>
    </div>
  </div>

  <!-- Add Property -->
  <div class="col-md-4">
    <div class="dash-card">
      <div class="dash-icon icon-green"><i class="bi bi-plus-circle"></i></div>
      <h5>Add Property</h5>
      <p class="text-muted">Post a new rental property</p>
      <a href="add-property.jsp" class="btn btn-outline-success dash-btn w-100">
        Add Property
      </a>
    </div>
  </div>

  <!-- Analytics -->
  <div class="col-md-4">
    <div class="dash-card">
      <div class="dash-icon icon-orange"><i class="bi bi-bar-chart-line"></i></div>
      <h5>Analytics</h5>
      <p class="text-muted">Property performance</p>
      <a href="analytics" class="btn btn-outline-warning dash-btn w-100">
        View Analytics
      </a>
    </div>
  </div>

  <!-- Booking Requests -->
  <div class="col-md-4">
    <div class="dash-card">
      <div class="dash-icon icon-red"><i class="bi bi-envelope-paper"></i></div>
      <h5>Booking Requests</h5>
      <p class="text-muted">Tenant booking activity</p>
      <a href="bookingRequests" class="btn btn-outline-danger dash-btn w-100">
        View Requests
      </a>
    </div>
  </div>

  <!-- ✅ MOVE-IN STATUS (NEW & CLICKABLE) -->
  <div class="col-md-4">
    <div class="dash-card border border-success">
      <div class="dash-icon icon-green">
        <i class="bi bi-house-check"></i>
      </div>
      <h5>Move-in Status</h5>
      <p class="text-muted">Tenant has completed move-in</p>
      <a href="<%= request.getContextPath() %>/occupiedProperties"
         class="btn btn-outline-success dash-btn w-100">
        View Rented Property
      </a>
    </div>
  </div>

<!-- Rent Payments (Landlord) -->
<div class="col-md-4">
  <div class="dash-card">
    <div class="dash-icon icon-blue">
      <i class="bi bi-cash-stack"></i>
    </div>
    <h5>Rent Payments</h5>
    <p class="text-muted">View rent received from tenants</p>
    <a href="<%= request.getContextPath() %>/landlord-payments"
       class="btn btn-outline-primary dash-btn w-100">
      View Payments
    </a>
  </div>
</div>


</div>

<!-- ================= TENANT ================= -->
<% } else { %>

<div class="row g-4">

  <!-- Saved Properties -->
  <div class="col-md-6 col-lg-4">
    <div class="dash-card">
      <div class="dash-icon icon-red"><i class="bi bi-heart"></i></div>
      <h5>Saved Properties</h5>
      <p class="text-muted">Your favorites</p>
      <a href="saved-properties.jsp" class="btn btn-outline-danger dash-btn w-100">
        View Saved
      </a>
    </div>
  </div>

  <!-- Booking Requests -->
  <div class="col-md-6 col-lg-4">
    <div class="dash-card">
      <div class="dash-icon icon-green"><i class="bi bi-clipboard-check"></i></div>
      <h5>My Booking Requests</h5>
      <p class="text-muted">Track status</p>
      <a href="myBookingRequests" class="btn btn-outline-success dash-btn w-100">
        View Status
      </a>
    </div>
  </div>

  <!-- Move-in Checklist -->
  <% if (approvedBookingId != null) { %>
  <div class="col-md-6 col-lg-4">
    <div class="dash-card">
      <div class="dash-icon icon-blue"><i class="bi bi-list-check"></i></div>
      <h5>Move-in Checklist</h5>
      <p class="text-muted">Track your move-in progress</p>
      <a href="moveInChecklist?bookingId=<%= approvedBookingId %>"
         class="btn btn-outline-primary dash-btn w-100">
        View Checklist
      </a>
    </div>
  </div>
  <% } %>
  
  <!-- Payment History -->
<div class="col-md-6 col-lg-4">
  <div class="dash-card">
    <div class="dash-icon icon-blue">
      <i class="bi bi-receipt"></i>
    </div>
    <h5>Payment History</h5>
    <p class="text-muted">View all rent payments</p>
    <a href="<%= request.getContextPath() %>/payment-history.jsp"
       class="btn btn-outline-primary dash-btn w-100">
      View History
    </a>
  </div>
</div>
  
  

  <!-- Hero -->
  <div class="col-lg-8">
    <div class="tenant-hero h-100">
      <h4>Find your next home 🏡</h4>
      <p class="mb-4">
        Browse verified listings and connect with landlords directly.
      </p>
      <a href="properties" class="btn btn-light dash-btn">
        Browse Properties
      </a>
    </div>
  </div>

</div>

<% } %>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>