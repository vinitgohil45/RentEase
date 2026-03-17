<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Admin – Properties | RentEase</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f6f9;
    padding: 20px;
}
a {
    text-decoration: none;
    color: #2c3e50;
    font-weight: bold;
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
.status-available {
    color: green;
    font-weight: bold;
}
.status-occupied {
    color: red;
    font-weight: bold;
}
</style>
</head>

<body>

<a href="dashboard">← Back to Dashboard</a>

<h2>All Properties</h2>

<table>
<tr>
    <th>ID</th>
    <th>Title</th>
    <th>Location</th>
    <th>Rent (₹)</th>
    <th>Status</th>
</tr>

<%
List<Map<String,String>> properties =
        (List<Map<String,String>>) request.getAttribute("properties");

if (properties != null && !properties.isEmpty()) {
    for (Map<String,String> p : properties) {
        String status = p.get("status");
%>
<tr>
    <td><%= p.get("id") %></td>
    <td><%= p.get("title") %></td>
    <td><%= p.get("location") %></td>
    <td><%= p.get("rent") %></td>
    <td class="<%= "occupied".equalsIgnoreCase(status) ? "status-occupied" : "status-available" %>">
        <%= status %>
    </td>
</tr>
<%
    }
} else {
%>
<tr>
    <td colspan="5">No properties found</td>
</tr>
<%
}
%>

</table>

</body>
</html>
