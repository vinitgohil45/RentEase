<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Admin – Users | RentEase</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f6f9;
    padding: 20px;
}
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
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
</style>
</head>

<body>

<h2>All Users</h2>

<table>
<tr>
    <th>ID</th>
    <th>Full Name</th>
    <th>Email</th>
    <th>Phone</th>
    <th>Role</th>
</tr>

<%
List<Map<String,String>> users =
        (List<Map<String,String>>) request.getAttribute("users");

if (users != null && !users.isEmpty()) {
    for (Map<String,String> u : users) {
%>
<tr>
    <td><%= u.get("id") %></td>
    <td><%= u.get("fullname") %></td>
    <td><%= u.get("email") %></td>
    <td><%= u.get("phone") %></td>
    <td><%= u.get("role") %></td>
</tr>
<%
    }
} else {
%>
<tr>
    <td colspan="5">No users found</td>
</tr>
<%
}
%>

</table>

</body>
</html>
