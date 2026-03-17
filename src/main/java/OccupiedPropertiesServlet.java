import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/occupiedProperties")
public class OccupiedPropertiesServlet extends HttpServlet {

    private static final String JDBC_URL =
        "jdbc:mysql://localhost:3306/rentaldb?serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String landlordEmail = (String) session.getAttribute("userEmail");
        List<Map<String, String>> properties = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection()) {

                String sql =
                    "SELECT p.title, p.location, p.rent, " +
                    "br.tenant_email, br.request_date AS move_in_date, " +
                    "u.fullname AS tenant_name, u.phone AS tenant_phone " +
                    "FROM booking_requests br " +
                    "JOIN properties p ON p.id = br.property_id " +
                    "LEFT JOIN users u ON br.tenant_email = u.email " +
                    "WHERE p.landlord_email = ? " +
                    "AND br.status = 'MOVE_IN_COMPLETED'";

                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, landlordEmail);

                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    Map<String, String> row = new HashMap<>();
                    row.put("title", rs.getString("title"));
                    row.put("location", rs.getString("location"));
                    row.put("rent", rs.getString("rent"));
                    row.put("tenant_email", rs.getString("tenant_email"));
                    row.put("tenant_name",
                            rs.getString("tenant_name") != null
                                    ? rs.getString("tenant_name")
                                    : rs.getString("tenant_email"));
                    row.put("tenant_phone",
                            rs.getString("tenant_phone") != null
                                    ? rs.getString("tenant_phone")
                                    : "Not Provided");
                    row.put("move_in_date", rs.getString("move_in_date"));
                    properties.add(row);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("properties", properties);
        request.getRequestDispatcher("occupied-properties.jsp")
               .forward(request, response);
    }
}
