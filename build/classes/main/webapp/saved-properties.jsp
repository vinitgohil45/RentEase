<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>

<%
String email = (String) session.getAttribute("userEmail");
if (email == null) {
    response.sendRedirect("login.jsp");
    return;
}

String keyword = request.getParameter("q");
if (keyword == null) keyword = "";

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = utils.DBConfig.getConnection();

PreparedStatement ps = con.prepareStatement(
 "SELECT p.* FROM properties p " +
 "JOIN saved_properties s ON p.id=s.property_id " +
 "WHERE s.user_email=? AND " +
 "(p.title LIKE ? OR p.location LIKE ? OR p.type LIKE ?)"
);

ps.setString(1, email);
ps.setString(2, "%" + keyword + "%");
ps.setString(3, "%" + keyword + "%");
ps.setString(4, "%" + keyword + "%");

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>Saved Properties | RentEase</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">
<jsp:include page="navbar.jsp"/>

<div class="container mt-4">

<h4 class="mb-3">Saved Properties</h4>

<!-- 🔍 SEARCH BAR -->
<form class="mb-4">
  <input type="text"
         name="q"
         value="<%= keyword %>"
         class="form-control"
         placeholder="Search by title, location or type">
</form>

<div class="row">

<%
boolean hasData = false;
while (rs.next()) {
    hasData = true;
%>
  <div class="col-md-4 mb-3">
    <div class="card shadow-sm h-100">
      <div class="card-body">
        <h5><%= rs.getString("title") %></h5>
        <p class="text-muted mb-1"><%= rs.getString("location") %></p>
        <p><strong>₹<%= rs.getDouble("rent") %>/month</strong></p>

        <!-- VIEW -->
        <a href="details.jsp?id=<%= rs.getInt("id") %>"
           class="btn btn-sm btn-primary w-100 mb-2">
           View
        </a>

        <!-- UNSAVE -->
        <form action="removeSaved" method="post">
            <input type="hidden" name="propertyId" value="<%= rs.getInt("id") %>">
            <button class="btn btn-sm btn-outline-danger w-100">
                Remove from Saved
            </button>
        </form>
      </div>
    </div>
  </div>
<%
}

if (!hasData) {
%>
  <div class="col-12">
    <div class="alert alert-info text-center">
      No saved properties found
    </div>
  </div>
<%
}

rs.close();
ps.close();
con.close();
%>

</div>
</div>

</body>
</html>
