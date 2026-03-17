<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page session="true" %>

<%
    // 🔐 AUTH CHECK
    String userEmail = (String) session.getAttribute("userEmail");
    String role = (String) session.getAttribute("role");

    if (userEmail == null || !"tenant".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    // ✅ SAFE PARAMETER HANDLING
    String propertyId = request.getParameter("propertyId");
    String amountStr = request.getParameter("amount");

    if (propertyId == null) propertyId = "";
    if (amountStr == null) amountStr = "0.00";
%>

<!DOCTYPE html>
<html>
<head>
    <title>Pay Rent | RentEase</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            min-height: 100vh;
            background: radial-gradient(circle at top left, #1e293b, #020617);
            font-family: 'Segoe UI', system-ui, sans-serif;
            color: #fff;
        }

        .payment-wrap {
            margin-top: 80px;
            background: rgba(255, 255, 255, 0.96);
            border-radius: 20px;
            padding: 40px;
            color: #333;
            box-shadow: 0 40px 90px rgba(0, 0, 0, 0.5);
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        .form-label {
            font-weight: 600;
            color: #4b5563;
        }

        .btn-pay {
            background: linear-gradient(135deg, #3b82f6, #2563eb);
            color: white;
            font-weight: 600;
            padding: 12px;
            border-radius: 12px;
            border: none;
        }

        .btn-pay:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(37, 99, 235, 0.4);
        }

        .amount-display {
            font-size: 2rem;
            font-weight: 800;
            color: #16a34a;
            text-align: center;
            margin-bottom: 20px;
        }
    </style>
</head>

<body>

<jsp:include page="navbar.jsp"/>

<div class="container mb-5">
    <div class="payment-wrap">

        <h3 class="text-center mb-4 fw-bold">Make Rent Payment</h3>

        <div class="amount-display">
            ₹ <%= amountStr %>
        </div>

        <form action="<%= request.getContextPath() %>/pay-rent" method="post">

            <input type="hidden" name="propertyId" value="<%= propertyId %>">
            <input type="hidden" name="amount" value="<%= amountStr %>">

            <!-- MONTH -->
            <div class="mb-3">
                <label class="form-label">Payment For Month</label>
                <select class="form-select" name="paymentMonth" required>
                    <option value="" disabled selected>Select Month</option>

                    <%
                        String[] months = {
                            "January","February","March","April","May","June",
                            "July","August","September","October","November","December"
                        };

                        java.util.Calendar cal = java.util.Calendar.getInstance();
                        int year = cal.get(java.util.Calendar.YEAR);

                        for (String m : months) {
                    %>
                        <option value="<%= m + " " + year %>">
                            <%= m + " " + year %>
                        </option>
                    <% } %>
                </select>
            </div>

            <!-- PAYMENT METHOD -->
            <div class="mb-4">
                <label class="form-label">Payment Method</label>

                <div class="form-check p-3 border rounded mb-2 bg-light">
                    <input class="form-check-input" type="radio" name="paymentMethod" value="Card" checked>
                    <label class="form-check-label">
                        <i class="bi bi-credit-card text-primary"></i> Credit / Debit Card
                    </label>
                </div>

                <div class="form-check p-3 border rounded mb-2 bg-light">
                    <input class="form-check-input" type="radio" name="paymentMethod" value="UPI">
                    <label class="form-check-label">
                        <i class="bi bi-qr-code text-success"></i> UPI
                    </label>
                </div>

                <div class="form-check p-3 border rounded bg-light">
                    <input class="form-check-input" type="radio" name="paymentMethod" value="NetBanking">
                    <label class="form-check-label">
                        <i class="bi bi-bank text-warning"></i> Net Banking
                    </label>
                </div>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-pay btn-lg">
                    Pay Now <i class="bi bi-arrow-right-circle ms-2"></i>
                </button>
            </div>

            <div class="text-center mt-3">
                <a href="<%= request.getContextPath() %>/myBookingRequests"
                   class="text-muted text-decoration-none">
                    Cancel
                </a>
            </div>

        </form>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
