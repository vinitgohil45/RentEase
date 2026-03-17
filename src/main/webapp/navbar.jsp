<%@ page session="true" %>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<%
    String userEmail = (String) session.getAttribute("userEmail");
    String role = (String) session.getAttribute("role");
%>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm sticky-top">
  <div class="container-fluid">

    <!-- Logo -->
    <a class="navbar-brand fw-bold" href="<%= request.getContextPath() %>/index.jsp">
      <i class="bi bi-house-door-fill text-info"></i> RentEase
    </a>

    <!-- Mobile Toggle -->
    <button class="navbar-toggler" type="button"
            data-bs-toggle="collapse"
            data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>

    <!-- Menu -->
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto align-items-lg-center gap-lg-2">

        <!-- Home -->
        <li class="nav-item">
          <a class="nav-link" href="<%= request.getContextPath() %>/index.jsp">
            <i class="bi bi-house"></i> Home
          </a>
        </li>

        <!-- Properties -->
        <li class="nav-item">
          <a class="nav-link" href="<%= request.getContextPath() %>/properties">
            <i class="bi bi-building"></i> Properties
          </a>
        </li>

        <% if (userEmail != null) { %>

        <!-- Dashboard -->
<!-- Dashboard (ROLE BASED) -->
<li class="nav-item">
  <% if ("admin".equalsIgnoreCase(role)) { %>
    <a class="nav-link" href="<%= request.getContextPath() %>/admin/dashboard">
      <i class="bi bi-speedometer2"></i> Dashboard
    </a>
  <% } else { %>
    <a class="nav-link" href="<%= request.getContextPath() %>/dashboard">
      <i class="bi bi-speedometer2"></i> Dashboard
    </a>
  <% } %>
</li>



          <% if ("landlord".equalsIgnoreCase(role)) { %>
          <!-- Add Property (Landlord only) -->
          <li class="nav-item">
            <a class="nav-link text-warning fw-semibold"
               href="<%= request.getContextPath() %>/add-property.jsp">
              <i class="bi bi-plus-circle"></i> Add Property
            </a>
          </li>
          <% } %>

          <!-- Profile (Inbox + Logout inside profile) -->
          <li class="nav-item">
            <a class="nav-link" href="<%= request.getContextPath() %>/profile.jsp">
              <i class="bi bi-person-circle"></i> Profile
            </a>
          </li>

        <% } else { %>

          <!-- Login -->
          <li class="nav-item">
            <a class="nav-link" href="<%= request.getContextPath() %>/login.jsp">
              <i class="bi bi-box-arrow-in-right"></i> Login
            </a>
          </li>

          <!-- Register -->
          <li class="nav-item">
            <a class="btn btn-outline-info btn-sm ms-lg-2"
               href="<%= request.getContextPath() %>/register.jsp">
              Register
            </a>
          </li>

        <% } %>

      </ul>
    </div>
  </div>
</nav>
