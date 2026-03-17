<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page session="true" %>

<%
    /* ================= AUTH CHECK ================= */
    String userEmail = (String) session.getAttribute("userEmail");
    String role = (String) session.getAttribute("role");

    if (userEmail == null || !"tenant".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    /* ================= DB CONFIG ================= */
    String JDBC_URL =
        "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "vinit";
%>

<!DOCTYPE html>
<html>
<head>
    <title>Payment History | RentEase</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body{
            min-height:100vh;
            background:linear-gradient(135deg,#f8fafc,#e2e8f0);
            font-family:'Segoe UI',system-ui,sans-serif;
            color:#1e293b;
        }
        .history-container{
            max-width:1000px;
            margin:100px auto 40px;
            padding:0 20px;
        }
        .history-card{
            background:#fff;
            border-radius:20px;
            padding:30px;
            box-shadow:0 10px 30px rgba(0,0,0,.05);
        }
        .amount-text{font-weight:700}
        .status-badge{
            background:#dcfce7;
            color:#166534;
            padding:6px 12px;
            border-radius:50px;
            font-size:.85rem;
            font-weight:600;
        }
    </style>
</head>

<body>

<jsp:include page="navbar.jsp"/>

<div class="history-container">
    <div class="history-card">

        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="fw-bold mb-0">Payment History</h2>
                <p class="text-muted mb-0">Track your rent payments</p>
            </div>
            <a href="<%= request.getContextPath() %>/dashboard"
               class="btn btn-outline-secondary">
                <i class="bi bi-arrow-left me-2"></i>Back to Dashboard
            </a>
        </div>

        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>Date</th>
                        <th>Month</th>
                        <th>Amount</th>
                        <th>Method</th>
                        <th>Status</th>
                        <th>Receipt</th>
                    </tr>
                </thead>
                <tbody>

                <%
                    boolean hasPayments = false;
                    NumberFormat currency =
                        NumberFormat.getCurrencyInstance(new Locale("en","IN"));

                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");

                        try (Connection con = utils.DBConfig.getConnection()) {

                            String sql =
                                "SELECT * FROM rent_payments " +
                                "WHERE tenant_email = ? " +
                                "ORDER BY payment_date DESC";

                            PreparedStatement ps = con.prepareStatement(sql);
                            ps.setString(1, userEmail);

                            ResultSet rs = ps.executeQuery();

                            while (rs.next()) {
                                hasPayments = true;

                                Timestamp date = rs.getTimestamp("payment_date");
                                String month = rs.getString("payment_month");
                                double amount = rs.getDouble("amount");
                                String method = rs.getString("payment_method");

                                java.text.SimpleDateFormat sdf =
                                    new java.text.SimpleDateFormat("dd MMM yyyy, hh:mm a");
                %>

                <tr>
                    <td><%= sdf.format(date) %></td>
                    <td>
                        <span class="badge bg-light text-dark border">
                            <%= month %>
                        </span>
                    </td>
                    <td class="amount-text">
                        <%= currency.format(amount) %>
                    </td>
                    <td><%= method %></td>
                    <td>
                        <span class="status-badge">
                            <i class="bi bi-check-circle-fill me-1"></i>Paid
                        </span>
                    </td>
                    <td>
                        <button class="btn btn-sm btn-outline-secondary"
                                onclick="window.print()">
                            <i class="bi bi-download me-1"></i>Receipt
                        </button>
                    </td>
                </tr>

                <%
                            }
                        }
                    } catch (Exception e) {
                %>

                <tr>
                    <td colspan="6" class="text-danger text-center">
                        Error loading payments: <%= e.getMessage() %>
                    </td>
                </tr>

                <%
                    }

                    if (!hasPayments) {
                %>

                <tr>
                    <td colspan="6" class="text-center py-5">
                        <i class="bi bi-receipt fs-1 text-muted"></i>
                        <h5 class="mt-3 text-muted">No Payment History Found</h5>
                        <a href="<%= request.getContextPath() %>/myBookingRequests"
                           class="btn btn-primary mt-3">
                            Make a Payment
                        </a>
                    </td>
                </tr>

                <% } %>

                </tbody>
            </table>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
