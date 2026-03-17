<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.Map" %>

<!DOCTYPE html>
<html>
<head>
<title>Tenant Details | RentEase</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="container mt-5">
  <h3 class="mb-4">👤 Tenant Details</h3>

  <%
    Map<String,String> d =
        (Map<String,String>) request.getAttribute("details");
  %>

  <div class="card shadow-sm">
    <div class="card-body">
      <p><strong>Property:</strong> <%= d.get("title") %></p>
      <p><strong>Location:</strong> <%= d.get("location") %></p>
      <p><strong>Rent:</strong> ₹ <%= d.get("rent") %></p>
      <hr>
      <p><strong>Tenant Name:</strong> <%= d.get("tenant_name") %></p>
      <p><strong>Email:</strong>
        <a href="mailto:<%= d.get("tenant_email") %>">
          <%= d.get("tenant_email") %>
        </a>
      </p>
      <p><strong>Move-in Date:</strong> <%= d.get("move_in_date") %></p>
      <p><strong>Booking ID:</strong> <%= d.get("booking_id") %></p>
    </div>
  </div>

  <a href="<%= request.getContextPath() %>/occupiedProperties"
     class="btn btn-secondary mt-3">
    ← Back to Rented Properties
  </a>
</div>

</body>
</html>
