<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Rented Property | RentEase</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">
</head>

<body>

<div class="container mt-5">

  <!-- HEADER -->
  <div class="d-flex justify-content-between align-items-center mb-4">
    <h3>🏠 Rented Property</h3>

    <a href="<%= request.getContextPath() %>/occupied-properties-print"
       target="_blank"
       class="btn btn-outline-dark">
      📄 Export as PDF
    </a>
  </div>

  <%
    List<Map<String,String>> properties =
        (List<Map<String,String>>) request.getAttribute("properties");
  %>

  <% if (properties == null || properties.isEmpty()) { %>

    <div class="alert alert-warning">
      No occupied properties found.
    </div>

  <% } else { %>

    <table class="table table-bordered table-hover shadow-sm align-middle">
      <thead class="table-dark">
        <tr>
          <th>Property</th>
          <th>Location</th>
          <th>Tenant Details</th>
          <th>Rent</th>
          <th>Move-in Date</th>
          <th>Status</th>
        </tr>
      </thead>

      <tbody>
        <% for (Map<String,String> p : properties) { %>
          <tr>
            <td><strong><%= p.get("title") %></strong></td>

            <td><%= p.get("location") %></td>

            <!-- ✅ TENANT DETAILS -->
            <td>
              <strong><%= p.get("tenant_name") %></strong><br>
              <small class="text-muted"><%= p.get("tenant_email") %></small><br>
              <small>📞 <%= p.get("tenant_phone") %></small>
            </td>

            <td>₹ <%= p.get("rent") %></td>

            <td><%= p.get("move_in_date") %></td>

            <td>
              <span class="badge bg-success">Occupied</span>
            </td>
          </tr>
        <% } %>
      </tbody>
    </table>

  <% } %>

  <a href="<%= request.getContextPath() %>/dashboard"
     class="btn btn-secondary mt-3">
    ← Back to Dashboard
  </a>

</div>

</body>
</html>
