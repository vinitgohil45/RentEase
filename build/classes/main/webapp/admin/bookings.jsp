<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>

<%
    // 🔐 ADMIN SECURITY CHECK (BLOCK DIRECT JSP ACCESS)
    String role = (String) session.getAttribute("role");
    if (role == null || !"admin".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin – Booking Requests | RentEase</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f6f9;
    padding: 20px;
}
a {
    text-decoration: none;
    font-weight: bold;
    color: #2c3e50;
}
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    margin-top: 15px;
}
th, td {
    padding: 10px;
    border: 1px solid #ddd;
}
th {
    background: #2c3e50;
    color: white;
}
tr:nth-child(even) {
    background: #f2f2f2;
}
.status-approved { color: green; font-weight: bold; }
.status-pending { color: orange; font-weight: bold; }
.status-rejected { color: red; font-weight: bold; }
.status-unknown { color: gray; font-weight: bold; }
</style>
</head>

<body>

<!-- ✅ SAFE BACK LINK -->
<a href="<%= request.getContextPath() %>/admin/dashboard">← Back to Dashboard</a>

<h2>Booking Requests</h2>

<table>
<tr>
    <th>ID</th>
    <th>Tenant</th>
    <th>Property</th>
    <th>Status</th>
    <th>Request Date</th>
</tr>

<%
List<Map<String,String>> bookings =
        (List<Map<String,String>>) request.getAttribute("bookings");

if (bookings != null && !bookings.isEmpty()) {
    for (Map<String,String> b : bookings) {

        String status = b.get("status");
        if (status == null || status.trim().isEmpty()) {
            status = "unknown";
        }
%>
<tr>
    <td><%= b.get("id") %></td>
    <td><%= b.get("tenant") %></td>
    <td><%= b.get("property") %></td>
    <td class="status-<%= status.toLowerCase() %>">
        <%= status %>
    </td>
    <td><%= b.get("date") %></td>
</tr>
<%
    }
} else {
%>
<tr>
    <td colspan="5">No booking requests found</td>
</tr>
<%
}
%>

</table>

</body>
</html>
