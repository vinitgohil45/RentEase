import java.io.IOException;
import java.sql.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/landlord-payments")
public class LandlordPaymentsServlet extends HttpServlet {

    private static final String JDBC_URL =
        "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || !"landlord".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect("login.jsp");
            return;
        }

        String landlordEmail = (String) session.getAttribute("userEmail");
        List<Map<String, String>> payments = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection()) {

                String sql =
                    "SELECT rp.payment_date, rp.payment_month, rp.amount, rp.payment_method, " +
                    "rp.tenant_email, p.title AS property_title " +
                    "FROM rent_payments rp " +
                    "JOIN properties p ON rp.property_id = p.id " +
                    "WHERE p.landlord_email = ? " +
                    "ORDER BY rp.payment_date DESC";

                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, landlordEmail);

                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    Map<String, String> row = new HashMap<>();
                    row.put("date", rs.getString("payment_date"));
                    row.put("month", rs.getString("payment_month"));
                    row.put("amount", rs.getString("amount"));
                    row.put("method", rs.getString("payment_method"));
                    row.put("tenant", rs.getString("tenant_email"));
                    row.put("property", rs.getString("property_title"));

                    payments.add(row);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("payments", payments);
        request.getRequestDispatcher("landlord-payments.jsp")
               .forward(request, response);
    }
}
