<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page session="true" %>

<%
    String userEmail = (String) session.getAttribute("userEmail");
    String role = (String) session.getAttribute("role");

    // 🔐 BLOCK UNAUTHORIZED ACCESS
    if (userEmail == null || !"admin".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // ✅ SAFE FALLBACKS (IN CASE SERVLET NOT HIT)
    Integer totalUsers = (Integer) request.getAttribute("totalUsers");
    Integer totalProperties = (Integer) request.getAttribute("totalProperties");
    Integer occupiedProperties = (Integer) request.getAttribute("occupiedProperties");

    if (totalUsers == null) totalUsers = 0;
    if (totalProperties == null) totalProperties = 0;
    if (occupiedProperties == null) occupiedProperties = 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
<title>Admin Dashboard | RentEase</title>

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
</style>
</head>

<body>

<!-- ✅ NAVBAR -->
<jsp:include page="/navbar.jsp"/>

<div class="dashboard-shell">

  <div class="dashboard-header">
    <h2>Admin Dashboard</h2>
    <p>System overview & monitoring</p>
  </div>

  <div class="row g-4">

    <!-- USERS -->
    <div class="col-md-4">
      <div class="dash-card">
        <div class="dash-icon icon-blue">
          <i class="bi bi-people"></i>
        </div>
        <h5>Total Users</h5>
        <p class="text-muted">Tenants & landlords</p>
        <h3><%= totalUsers %></h3>
        <a href="<%= request.getContextPath() %>/admin/users"
           class="btn btn-outline-primary dash-btn w-100 mt-3">
          View Users
        </a>
      </div>
    </div>

    <!-- PROPERTIES -->
    <div class="col-md-4">
      <div class="dash-card">
        <div class="dash-icon icon-green">
          <i class="bi bi-building"></i>
        </div>
        <h5>Total Properties</h5>
        <p class="text-muted">Listed rentals</p>
        <h3><%= totalProperties %></h3>
        <a href="<%= request.getContextPath() %>/admin/properties"
           class="btn btn-outline-success dash-btn w-100 mt-3">
          View Properties
        </a>
      </div>
    </div>

    <!-- OCCUPIED -->
    <div class="col-md-4">
      <div class="dash-card">
        <div class="dash-icon icon-orange">
          <i class="bi bi-house-check"></i>
        </div>
        <h5>Occupied Properties</h5>
        <p class="text-muted">Currently rented</p>
        <h3><%= occupiedProperties %></h3>
        <a href="<%= request.getContextPath() %>/admin/occupied-properties"
           class="btn btn-outline-warning dash-btn w-100 mt-3">
          View Occupied
        </a>
      </div>
    </div>

    <!-- BOOKINGS -->
    <div class="col-md-4">
      <div class="dash-card">
        <div class="dash-icon icon-red">
          <i class="bi bi-clipboard-data"></i>
        </div>
        <h5>Booking Requests</h5>
        <p class="text-muted">System activity</p>
        <a href="<%= request.getContextPath() %>/admin/bookings"
           class="btn btn-outline-danger dash-btn w-100">
          View Requests
        </a>
      </div>
    </div>
    
    <!-- Admin: All Rent Payments -->
<div class="col-md-4">
  <div class="dash-card">
    <div class="dash-icon icon-blue">
      <i class="bi bi-cash-coin"></i>
    </div>
    <h5>All Rent Payments</h5>
    <p class="text-muted">View platform transactions</p>
    <a href="<%= request.getContextPath() %>/admin/payments"
   class="btn btn-outline-primary dash-btn w-100">
   View Payments
</a>

  </div>
</div>
    

  </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
