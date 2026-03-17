import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/myListings")
public class MyListingsServlet extends HttpServlet {

    private static final String JDBC_URL =
        "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String email = (String) session.getAttribute("userEmail");
        String role  = (String) session.getAttribute("role");

        if (email == null || role == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        if (!"landlord".equalsIgnoreCase(role)) {
            resp.sendRedirect("unauthorized.jsp");
            return;
        }

        // ✅ FIXED SQL: added status
        String sql =
            "SELECT id, title, rent, location, type, image, description, status " +
            "FROM properties WHERE landlord_email=? ORDER BY id DESC";

        List<LinkedHashMap<String, Object>> properties = new ArrayList<>();

        try (Connection con = utils.DBConfig.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {

                    LinkedHashMap<String, Object> map = new LinkedHashMap<>();
                    map.put("id", rs.getInt("id"));
                    map.put("title", rs.getString("title"));
                    map.put("rent", rs.getDouble("rent"));
                    map.put("location", rs.getString("location"));
                    map.put("type", rs.getString("type"));
                    map.put("image", rs.getString("image"));
                    map.put("description", rs.getString("description"));
                    map.put("status", rs.getString("status")); // ✅ FIXED

                    properties.add(map);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Unable to load listings");
        }

        req.setAttribute("properties", properties);
        req.getRequestDispatcher("myListings.jsp").forward(req, resp);
    }
}
