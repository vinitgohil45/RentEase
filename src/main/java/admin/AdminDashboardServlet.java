package admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/rentaldb"
            + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata";

    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔐 ADMIN SESSION CHECK (IMPORTANT)
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int totalUsers = 0;
        int totalProperties = 0;
        int occupiedProperties = 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection()) {

                // ✅ TOTAL USERS (tenant + landlord)
                String q1 = "SELECT COUNT(*) FROM users WHERE role IN ('tenant','landlord')";
                try (PreparedStatement ps = con.prepareStatement(q1);
                        ResultSet rs = ps.executeQuery()) {
                    if (rs.next())
                        totalUsers = rs.getInt(1);
                }

                // ✅ TOTAL PROPERTIES
                String q2 = "SELECT COUNT(*) FROM properties";
                try (PreparedStatement ps = con.prepareStatement(q2);
                        ResultSet rs = ps.executeQuery()) {
                    if (rs.next())
                        totalProperties = rs.getInt(1);
                }

                // ✅ OCCUPIED PROPERTIES
                // We count properties that have an active booking status.
                // This matches the logic in AdminOccupiedPropertiesServlet.
                String q3 = "SELECT COUNT(DISTINCT p.id) FROM properties p " +
                        "JOIN booking_requests br ON br.property_id = p.id " +
                        "WHERE p.availability_status = 'OCCUPIED' " +
                        "AND br.status IN ('APPROVED', 'PAID', 'RENTED', 'MOVE_IN_COMPLETED')";

                try (PreparedStatement ps = con.prepareStatement(q3);
                        ResultSet rs = ps.executeQuery()) {
                    if (rs.next())
                        occupiedProperties = rs.getInt(1);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error loading admin dashboard", e);
        }

        // ✅ SEND DATA TO JSP
        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalProperties", totalProperties);
        request.setAttribute("occupiedProperties", occupiedProperties);

        // ✅ FORWARD (NOT REDIRECT)
        request.getRequestDispatcher("/admin/dashboard.jsp")
                .forward(request, response);
    }
}
