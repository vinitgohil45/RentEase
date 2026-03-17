import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/bookingRequests")
public class BookingRequestsServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/rentaldb?serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String role = (String) session.getAttribute("role");
        if (!"landlord".equalsIgnoreCase(role)) {
            resp.sendRedirect("unauthorized.jsp");
            return;
        }

        String landlordEmail = (String) session.getAttribute("userEmail");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            java.util.List<java.util.Map<String, Object>> requestList = new java.util.ArrayList<>();

            try (Connection con = utils.DBConfig.getConnection();
                    PreparedStatement ps = con.prepareStatement(
                            "SELECT br.id, br.status, br.tenant_email, p.title " +
                                    "FROM booking_requests br " +
                                    "JOIN properties p ON br.property_id = p.id " +
                                    "WHERE br.landlord_email = ? " +
                                    "ORDER BY br.id DESC")) {

                ps.setString(1, landlordEmail);

                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        java.util.Map<String, Object> map = new java.util.HashMap<>();
                        map.put("id", rs.getInt("id"));
                        map.put("status", rs.getString("status"));
                        map.put("tenant_email", rs.getString("tenant_email"));
                        map.put("title", rs.getString("title"));
                        requestList.add(map);
                    }
                }
            }

            req.setAttribute("requests", requestList);
            req.getRequestDispatcher("booking-requests.jsp")
                    .forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
