<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Rented Properties – RentEase</title>

<style>
  body{
    font-family: Arial, sans-serif;
    padding:40px;
    color:#000;
  }

  h2{
    text-align:center;
    margin-bottom:10px;
  }

  .sub{
    text-align:center;
    font-size:14px;
    margin-bottom:30px;
    color:#555;
  }

  table{
    width:100%;
    border-collapse:collapse;
    font-size:14px;
  }

  th, td{
    border:1px solid #000;
    padding:10px;
    vertical-align:top;
  }

  th{
    background:#f2f2f2;
    font-weight:bold;
  }

  .status{
    font-weight:bold;
    color:green;
  }

  @media print{
    button{ display:none; }
  }
</style>
</head>

<body onload="window.print()">

<h2>🏠 Rented Properties – RentEase</h2>
<div class="sub">Official Occupied Property Report</div>

<%
  List<Map<String,String>> properties =
      (List<Map<String,String>>) request.getAttribute("properties");
%>

<table>
  <thead>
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
  <% if (properties != null && !properties.isEmpty()) {
       for (Map<String,String> p : properties) { %>

    <tr>
      <td><strong><%= p.get("title") %></strong></td>

      <td><%= p.get("location") %></td>

      <td>
        <strong><%= p.get("tenant_name") %></strong><br>
        <%= p.get("tenant_email") %><br>
        📞 <%= p.get("tenant_phone") %>
      </td>

      <td>₹ <%= p.get("rent") %></td>

      <td><%= p.get("move_in_date") %></td>

      <td class="status">Occupied</td>
    </tr>

  <% } } else { %>
    <tr>
      <td colspan="6" style="text-align:center;">
        No occupied properties found.
      </td>
    </tr>
  <% } %>
  </tbody>
</table>

</body>
</html>