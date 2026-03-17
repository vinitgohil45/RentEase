<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>

<%
    String role = (String) session.getAttribute("role");
    if (role == null || !"admin".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<title>Occupied Properties | Admin</title>

<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
  background:#f4f6f9;
  padding:30px;
  font-family:'Segoe UI',system-ui,sans-serif;
}
.table{
  background:white;
}
</style>
</head>

<body>

<a href="<%= request.getContextPath() %>/admin/dashboard"
   class="btn btn-secondary mb-3">
← Back to Dashboard
</a>

<h3 class="mb-3">Occupied Properties</h3>

<table class="table table-bordered table-striped align-middle">
  <thead class="table-dark">
    <tr>
      <th>ID</th>
      <th>Title</th>
      <th>Location</th>
      <th>Landlord</th>
      <th>Tenant</th>
      <th>Rent</th>
      <th>Status</th>
    </tr>
  </thead>
  <tbody>

<%
List<Map<String,String>> properties =
    (List<Map<String,String>>) request.getAttribute("properties");

if (properties != null && !properties.isEmpty()) {
    for (Map<String,String> p : properties) {
%>
<tr>
  <td><%= p.get("id") %></td>
  <td><%= p.get("title") %></td>
  <td><%= p.get("location") %></td>
  <td><%= p.get("landlord") %></td>
  <td><strong><%= p.get("tenant") %></strong></td>
  <td>₹ <%= p.get("rent") %></td>
  <td class="fw-bold text-success"><%= p.get("status") %></td>
</tr>
<%
    }
} else {
%>
<tr>
  <td colspan="7" class="text-center text-muted">
    No occupied properties found
  </td>
</tr>
<%
}
%>

  </tbody>
</table>

</body>
</html>
