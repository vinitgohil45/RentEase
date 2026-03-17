import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/myBookingRequests")
public class TenantBookingRequestsServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String tenantEmail = (String) session.getAttribute("userEmail");
        java.util.List<java.util.Map<String, Object>> requestList = new java.util.ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = utils.DBConfig.getConnection();
                    PreparedStatement ps = con.prepareStatement(
                            "SELECT br.id, br.status, p.id AS property_id, p.title, p.location, p.rent " +
                                    "FROM booking_requests br " +
                                    "JOIN properties p ON br.property_id = p.id " +
                                    "WHERE br.tenant_email = ? " +
                                    "ORDER BY br.id DESC")) {

                ps.setString(1, tenantEmail);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        java.util.Map<String, Object> map = new java.util.HashMap<>();
                        map.put("booking_id", rs.getInt("id"));
                        map.put("status", rs.getString("status"));
                        map.put("property_id", rs.getInt("property_id"));
                        map.put("title", rs.getString("title"));
                        map.put("location", rs.getString("location"));
                        map.put("rent", rs.getDouble("rent"));
                        requestList.add(map);
                    }
                }
            }

            req.setAttribute("requests", requestList);
            req.getRequestDispatcher("my-booking-requests.jsp")
                    .forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(500);
        }
    }
}
