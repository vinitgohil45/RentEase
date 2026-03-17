<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html lang="en">
<head>
<title>Analytics | RentEase</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
body {
  background: linear-gradient(180deg,#f4f6f9,#eef1f6);
  font-family:'Segoe UI', sans-serif;
}

/* HEADER */
.analytics-hero {
  background: linear-gradient(135deg,#0d6efd,#6610f2);
  color:#fff;
  border-radius:20px;
  padding:32px;
  box-shadow:0 12px 30px rgba(0,0,0,0.15);
}

/* KPI CARD */
.kpi-card {
  background:rgba(255,255,255,0.9);
  border-radius:18px;
  padding:24px;
  box-shadow:0 10px 26px rgba(0,0,0,0.08);
  backdrop-filter: blur(8px);
  transition:.25s ease;
}

.kpi-card:hover {
  transform: translateY(-6px);
}

.kpi-value {
  font-size:30px;
  font-weight:700;
}

.kpi-label {
  font-size:14px;
  color:#6c757d;
}

.kpi-icon {
  font-size:36px;
  opacity:.85;
}

/* INSIGHT */
.insight-card {
  background:#fff;
  border-radius:18px;
  padding:26px;
  box-shadow:0 10px 26px rgba(0,0,0,0.08);
}

.progress {
  height:8px;
  border-radius:20px;
}
</style>
</head>

<body>

<jsp:include page="navbar.jsp" />

<div class="container my-4">

  <!-- HERO -->
  <div class="analytics-hero mb-4">
    <h3 class="fw-semibold mb-1">
      <i class="bi bi-bar-chart-line"></i> Property Analytics
    </h3>
    <p class="mb-0 opacity-75">
      Performance insights based on your listed properties
    </p>
  </div>

  <!-- KPIs -->
  <div class="row g-4 mb-4">

    <div class="col-md-3">
      <div class="kpi-card">
        <div class="d-flex justify-content-between align-items-center">
          <div>
            <div class="kpi-value text-primary">${total}</div>
            <div class="kpi-label">Total Listings</div>
          </div>
          <i class="bi bi-building kpi-icon text-primary"></i>
        </div>
      </div>
    </div>

    <div class="col-md-3">
      <div class="kpi-card">
        <div class="d-flex justify-content-between align-items-center">
          <div>
            <div class="kpi-value text-success">${available}</div>
            <div class="kpi-label">Currently Available</div>
          </div>
          <i class="bi bi-check-circle kpi-icon text-success"></i>
        </div>
      </div>
    </div>

    <div class="col-md-3">
      <div class="kpi-card">
        <div class="d-flex justify-content-between align-items-center">
          <div>
            <div class="kpi-value text-danger">${rented}</div>
            <div class="kpi-label">Already Rented</div>
          </div>
          <i class="bi bi-house-lock kpi-icon text-danger"></i>
        </div>
      </div>
    </div>

    <div class="col-md-3">
      <div class="kpi-card">
        <div class="d-flex justify-content-between align-items-center">
          <div>
            <div class="kpi-value text-dark">₹${avgRent}</div>
            <div class="kpi-label">Average Rent</div>
          </div>
          <i class="bi bi-cash-stack kpi-icon text-dark"></i>
        </div>
      </div>
    </div>

  </div>

  <!-- INSIGHTS -->
  <div class="row g-4">

    <div class="col-md-6">
      <div class="insight-card">
        <h6 class="text-muted mb-1">Top Performing Location</h6>
        <h4 class="fw-semibold mb-2">
          <i class="bi bi-geo-alt-fill text-primary"></i>
          ${topLocation}
        </h4>
        <small class="text-muted">
          Location with the highest number of listings
        </small>
      </div>
    </div>

    <div class="col-md-6">
      <div class="insight-card">
        <h6 class="text-muted mb-2">Occupancy Rate</h6>

        <div class="d-flex justify-content-between mb-1">
          <small class="text-muted">Rented vs Total</small>
          <small class="fw-semibold">${occupancy}%</small>
        </div>

        <div class="progress">
          <div class="progress-bar bg-success"
               style="width:${occupancy}%">
          </div>
        </div>

        <small class="text-muted d-block mt-2">
          Higher occupancy indicates better rental performance
        </small>
      </div>
    </div>

  </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
