<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>

<%
String myEmail = (String) session.getAttribute("userEmail");
if (myEmail == null) {
    response.sendRedirect("login.jsp");
    return;
}

String JDBC_URL = "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&serverTimezone=UTC";
String DB_USER = "root";
String DB_PASS = "vinit";

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    // ✅ IMPORTANT: load MySQL driver
    Class.forName("com.mysql.cj.jdbc.Driver");

    con = utils.DBConfig.getConnection();

    ps = con.prepareStatement(
        "SELECT DISTINCT property_id, " +
        "CASE WHEN sender_email=? THEN receiver_email ELSE sender_email END AS otherUser, " +
        "MAX(sent_at) AS lastTime " +
        "FROM messages " +
        "WHERE sender_email=? OR receiver_email=? " +
        "GROUP BY property_id, otherUser " +
        "ORDER BY lastTime DESC"
    );

    ps.setString(1, myEmail);
    ps.setString(2, myEmail);
    ps.setString(3, myEmail);

    rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Inbox | RentEase</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
</head>

<body class="bg-light">

<jsp:include page="navbar.jsp"/>

<div class="container mt-5" style="max-width:620px;">
    <h4 class="mb-4 text-center">
        <i class="bi bi-chat-dots"></i> Inbox
    </h4>

<%
    boolean hasChats = false;
    while (rs.next()) {
        hasChats = true;
        int propertyId = rs.getInt("property_id");
        String otherUser = rs.getString("otherUser");
%>

    <div class="card mb-3 shadow-sm">
        <div class="card-body d-flex justify-content-between align-items-center">
            <div>
                <strong><%= otherUser %></strong><br>
                <small class="text-muted">Property ID: <%= propertyId %></small>
            </div>

            <a href="chat.jsp?propertyId=<%= propertyId %>&to=<%= otherUser %>"
               class="btn btn-outline-primary btn-sm">
                Open Chat
            </a>
        </div>
    </div>

<%
    }

    if (!hasChats) {
%>
    <div class="alert alert-info text-center">
        No conversations yet.
    </div>
<%
    }
%>

</div>

</body>
</html>

<%
} catch (Exception e) {
    e.printStackTrace();
    out.println("<p class='text-danger text-center'>Error loading inbox</p>");
} finally {
    try { if (rs != null) rs.close(); } catch (Exception e) {}
    try { if (ps != null) ps.close(); } catch (Exception e) {}
    try { if (con != null) con.close(); } catch (Exception e) {}
}
%>
