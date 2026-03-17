<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>

<%
    String userEmail = (String) session.getAttribute("userEmail");
    String role = (String) session.getAttribute("role");

    if (userEmail == null || !"landlord".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Map<String,String>> payments =
        (List<Map<String,String>>) request.getAttribute("payments");
%>

<!DOCTYPE html>
<html>
<head>
<title>Rent Payments | RentEase</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
  .search-box{
    max-width:320px;
  }
</style>
</head>

<body>

<jsp:include page="navbar.jsp"/>

<div class="container mt-5">

  <div class="d-flex justify-content-between align-items-center mb-4">
    <h3>💰 Rent Payments</h3>
    <a href="<%= request.getContextPath() %>/dashboard"
       class="btn btn-outline-secondary">
       ← Back to Dashboard
    </a>
  </div>

  <!-- 🔍 SEARCH BAR -->
  <div class="mb-3 d-flex justify-content-end">
    <input type="text" id="searchInput"
           class="form-control search-box"
           placeholder="Search property / tenant / month...">
  </div>

  <% if (payments == null || payments.isEmpty()) { %>

    <div class="alert alert-warning">
      No payments received yet.
    </div>

  <% } else { %>

  <table class="table table-bordered table-hover align-middle shadow-sm" id="paymentsTable">
    <thead class="table-dark">
      <tr>
        <th>Date</th>
        <th>Month</th>
        <th>Property</th>
        <th>Tenant</th>
        <th>Amount</th>
        <th>Method</th>
      </tr>
    </thead>
    <tbody>

    <% for (Map<String,String> p : payments) { %>
      <tr>
        <td><%= p.get("date") %></td>
        <td><%= p.get("month") %></td>
        <td class="fw-semibold"><%= p.get("property") %></td>
        <td><%= p.get("tenant") %></td>
        <td class="fw-bold text-success">₹ <%= p.get("amount") %></td>
        <td><%= p.get("method") %></td>
      </tr>
    <% } %>

    </tbody>
  </table>

  <% } %>

</div>

<script>
document.getElementById("searchInput").addEventListener("keyup", function () {
    let filter = this.value.toLowerCase();
    let rows = document.querySelectorAll("#paymentsTable tbody tr");

    rows.forEach(row => {
        let text = row.innerText.toLowerCase();
        row.style.display = text.includes(filter) ? "" : "none";
    });
});
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
