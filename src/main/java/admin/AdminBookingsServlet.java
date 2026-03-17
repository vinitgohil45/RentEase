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

@WebServlet("/admin/bookings")
public class AdminBookingsServlet extends HttpServlet {

    private static final String JDBC_URL =
            "jdbc:mysql://localhost:3306/rentaldb"
          + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";

    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔐 Admin security check
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        List<Map<String, String>> bookings = new ArrayList<>();

        String sql =
            "SELECT br.id, u.fullname AS tenant, p.title AS property, " +
            "br.status, br.request_date " +
            "FROM booking_requests br " +
            "JOIN users u ON br.tenant_email = u.email " +
            "JOIN properties p ON br.property_id = p.id " +
            "ORDER BY br.request_date DESC";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                System.out.println("✅ AdminBookingsServlet executed");

                while (rs.next()) {
                    Map<String, String> b = new HashMap<>();
                    b.put("id", rs.getString("id"));
                    b.put("tenant", rs.getString("tenant"));
                    b.put("property", rs.getString("property"));
                    b.put("status", rs.getString("status"));
                    b.put("date", rs.getString("request_date"));
                    bookings.add(b);
                }

                System.out.println("📊 Bookings fetched = " + bookings.size());
            }

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error fetching admin bookings", e);
        }

        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("/admin/bookings.jsp")
               .forward(request, response);
    }
}
