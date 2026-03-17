import java.io.IOException;
import java.sql.*;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/tenantDetails")
public class TenantDetailsServlet extends HttpServlet {

    private static final String JDBC_URL =
        "jdbc:mysql://localhost:3306/rentaldb?serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // 🔒 Security check
        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String landlordEmail = (String) session.getAttribute("userEmail");
        String bookingIdStr = request.getParameter("bookingId");

        if (bookingIdStr == null) {
            response.sendRedirect("occupiedProperties");
            return;
        }

        int bookingId = Integer.parseInt(bookingIdStr);

        Map<String, String> tenant = new HashMap<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection()) {

                PreparedStatement ps = con.prepareStatement(
                    "SELECT " +
                    " u.name, " +
                    " u.email, " +
                    " u.phone, " +
                    " p.title, " +
                    " p.location, " +
                    " p.rent, " +
                    " br.request_date AS move_in_date " +
                    "FROM booking_requests br " +
                    "JOIN users u ON br.tenant_email = u.email " +
                    "JOIN properties p ON br.property_id = p.id " +
                    "WHERE br.id = ? " +
                    "AND br.landlord_email = ? " +
                    "AND br.status = 'MOVE_IN_COMPLETED'"
                );

                ps.setInt(1, bookingId);
                ps.setString(2, landlordEmail);

                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    tenant.put("name", rs.getString("name"));
                    tenant.put("email", rs.getString("email"));
                    tenant.put("phone", rs.getString("phone"));
                    tenant.put("property", rs.getString("title"));
                    tenant.put("location", rs.getString("location"));
                    tenant.put("rent", rs.getString("rent"));
                    tenant.put("move_in_date", rs.getString("move_in_date"));
                } else {
                    response.sendRedirect("occupiedProperties");
                    return;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("tenant", tenant);
        request.getRequestDispatcher("tenant-details.jsp")
               .forward(request, response);
    }
}
