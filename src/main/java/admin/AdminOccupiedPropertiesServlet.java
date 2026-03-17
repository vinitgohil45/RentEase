package admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/occupied-properties")
public class AdminOccupiedPropertiesServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/rentaldb"
            + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata";

    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔐 ADMIN CHECK
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        List<Map<String, String>> properties = new ArrayList<>();

        String sql = "SELECT DISTINCT p.id, p.title, p.location, p.rent, p.landlord_email, " +
                "u.fullname AS tenant_name, p.availability_status " +
                "FROM properties p " +
                "JOIN booking_requests br ON br.property_id = p.id " +
                "JOIN users u ON u.email = br.tenant_email " +
                "WHERE p.availability_status = 'OCCUPIED' " +
                "AND br.status IN ('APPROVED', 'PAID', 'RENTED', 'MOVE_IN_COMPLETED')";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection();
                    PreparedStatement ps = con.prepareStatement(sql);
                    ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Map<String, String> p = new HashMap<>();
                    p.put("id", rs.getString("id"));
                    p.put("title", rs.getString("title"));
                    p.put("location", rs.getString("location"));
                    p.put("rent", rs.getString("rent"));
                    p.put("landlord", rs.getString("landlord_email"));
                    p.put("tenant", rs.getString("tenant_name"));
                    p.put("status", rs.getString("availability_status"));

                    properties.add(p);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error fetching occupied properties", e);
        }

        request.setAttribute("properties", properties);
        request.getRequestDispatcher("/admin/occupied-properties.jsp")
                .forward(request, response);
    }
}
