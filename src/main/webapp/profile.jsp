<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>

<%
    String email = (String) session.getAttribute("userEmail");
    String role  = (String) session.getAttribute("role");

    if (email == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // 🔔 UNREAD MESSAGE COUNT
    int unreadCount = 0;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = utils.DBConfig.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "SELECT COUNT(*) FROM messages WHERE receiver_email=? AND seen=FALSE"
        );
        ps.setString(1, email);

        ResultSet rs = ps.executeQuery();
        if (rs.next()) unreadCount = rs.getInt(1);

        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Profile | RentEase</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<style>
/* ===== PAGE BG ===== */
body{
  background:
    linear-gradient(rgba(0,0,0,.55),rgba(0,0,0,.55)),
    url("https://images.unsplash.com/photo-1560185127-6ed189bf02f4") center/cover fixed;
  font-family:'Segoe UI',system-ui,sans-serif;
}

/* ===== GLASS CARD ===== */
.profile-card{
  max-width:460px;
  margin:80px auto;
  background:rgba(255,255,255,.94);
  backdrop-filter:blur(18px);
  border-radius:24px;
  padding:32px;
  box-shadow:0 30px 60px rgba(0,0,0,.3);
  text-align:center;
}

/* ===== AVATAR ===== */
.avatar{
  font-size:90px;
  background:linear-gradient(135deg,#0d6efd,#20c997);
  -webkit-background-clip:text;
  -webkit-text-fill-color:transparent;
}

/* ===== ROLE BADGE ===== */
.role-badge{
  font-size:13px;
  padding:6px 14px;
  border-radius:20px;
}

/* ===== QUICK LINKS ===== */
.quick-card{
  border-radius:16px;
  padding:14px 16px;
  background:#f8f9fa;
  transition:.25s ease;
}
.quick-card:hover{
  background:#eef2f7;
  transform:translateX(4px);
}

/* ===== LOGOUT ===== */
.logout-btn{
  border-radius:16px;
}
</style>
</head>

<body>

<jsp:include page="navbar.jsp" />

<div class="profile-card">

    <!-- AVATAR -->
    <i class="bi bi-person-circle avatar"></i>

    <h5 class="mt-3 mb-1 fw-bold">My Profile</h5>

    <span class="badge bg-<%= "landlord".equalsIgnoreCase(role) ? "warning" : "success" %> role-badge mb-3">
        <%= role.toUpperCase() %>
    </span>

    <p class="text-muted small mb-0">Signed in as</p>
    <p class="fw-semibold"><%= email %></p>

    <hr>

    <!-- QUICK ACTIONS -->
    <div class="row g-2 text-start">

        <!-- Inbox -->
        <div class="col-12">
            <a href="inbox.jsp" class="text-decoration-none text-dark">
                <div class="quick-card d-flex justify-content-between align-items-center">
                    <span>
                        <i class="bi bi-chat-dots text-success me-2"></i>
                        Messages / Inbox
                    </span>
                    <%= unreadCount > 0
                        ? "<span class='badge bg-danger rounded-pill'>" + unreadCount + "</span>"
                        : "<i class='bi bi-chevron-right'></i>"
                    %>
                </div>
            </a>
        </div>

        <!-- Saved Properties -->
        <div class="col-12">
            <a href="saved-properties.jsp" class="text-decoration-none text-dark">
                <div class="quick-card d-flex justify-content-between align-items-center">
                    <span>
                        <i class="bi bi-bookmark-fill text-primary me-2"></i>
                        Saved Properties
                    </span>
                    <i class="bi bi-chevron-right"></i>
                </div>
            </a>
        </div>

        <!-- Dashboard -->
        <div class="col-12">
            <a href="dashboard.jsp" class="text-decoration-none text-dark">
                <div class="quick-card d-flex justify-content-between align-items-center">
                    <span>
                        <i class="bi bi-speedometer2 text-primary me-2"></i>
                        Dashboard
                    </span>
                    <i class="bi bi-chevron-right"></i>
                </div>
            </a>
        </div>

        <% if ("landlord".equalsIgnoreCase(role)) { %>
        <div class="col-12">
            <a href="add-property.jsp" class="text-decoration-none text-dark">
                <div class="quick-card d-flex justify-content-between align-items-center">
                    <span>
                        <i class="bi bi-plus-circle text-warning me-2"></i>
                        Add Property
                    </span>
                    <i class="bi bi-chevron-right"></i>
                </div>
            </a>
        </div>
        <% } %>

    </div>

    <hr class="my-4">

    <!-- LOGOUT -->
    <a href="<%= request.getContextPath() %>/logout"
       onclick="return confirm('Do you really want to logout?')"
       class="btn btn-danger w-100 logout-btn">
        <i class="bi bi-box-arrow-right"></i> Logout
    </a>

</div>

</body>
</html>
