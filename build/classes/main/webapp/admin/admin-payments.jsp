<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page session="true" %>
<%@ page import="java.util.List" %>
<%@ page import="property.Payment" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>

<%
    String role = (String) session.getAttribute("role");
    if (role == null || !"admin".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Payment> payments = (List<Payment>) request.getAttribute("payments");
    SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, hh:mm a");
    NumberFormat currency = NumberFormat.getCurrencyInstance(new Locale("en", "IN"));
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Payments | RentEase</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

<jsp:include page="/navbar.jsp"/>

<div class="container mt-5">
    <div class="d-flex justify-content-between mb-4">
        <h3>💰 All Rent Payments</h3>
        <a href="<%= request.getContextPath() %>/admin/dashboard" class="btn btn-outline-secondary">
            ← Back to Dashboard
        </a>
    </div>

    <table class="table table-bordered table-hover align-middle">
        <thead class="table-light">
            <tr>
                <th>Date</th>
                <th>Month</th>
                <th>Amount</th>
                <th>Method</th>
                <th>Property</th>
                <th>Tenant</th>
                <th>Landlord</th>
            </tr>
        </thead>
        <tbody>

        <% if (payments == null || payments.isEmpty()) { %>
            <tr>
                <td colspan="7" class="text-center text-muted py-4">
                    No payments found.
                </td>
            </tr>
        <% } else {
            for (Payment p : payments) { %>

            <tr>
                <td><%= sdf.format(p.getPaymentDate()) %></td>
                <td><%= p.getPaymentMonth() %></td>
                <td><%= currency.format(p.getAmount()) %></td>
                <td><%= p.getPaymentMethod() %></td>

                <td>
                    <strong><%= p.getPropertyTitle() %></strong><br>
                    <small>#<%= p.getPropertyId() %></small>
                </td>

                <td>
                    <%= p.getTenantName() %><br>
                    <small><%= p.getTenantEmail() %></small>
                </td>

                <td>
                    <%= p.getLandlordName() %><br>
                    <small><%= p.getLandlordEmail() %></small>
                </td>
            </tr>

        <% } } %>

        </tbody>
    </table>
</div>

</body>
</html>
