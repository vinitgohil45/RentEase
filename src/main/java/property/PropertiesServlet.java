package property;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/properties")
public class PropertiesServlet extends HttpServlet {

    private static final String JDBC_URL =
        "jdbc:mysql://localhost:3306/rentaldb?serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("q");
        String minRentStr = request.getParameter("minRent");
        String maxRentStr = request.getParameter("maxRent");

        Double minRent = null;
        Double maxRent = null;

        try {
            if (minRentStr != null && !minRentStr.trim().isEmpty()) {
                minRent = Double.parseDouble(minRentStr);
            }
            if (maxRentStr != null && !maxRentStr.trim().isEmpty()) {
                maxRent = Double.parseDouble(maxRentStr);
            }
        } catch (NumberFormatException ignored) {}

        List<Map<String, Object>> properties = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = utils.DBConfig.getConnection();

            // 🔒 SHOW ONLY AVAILABLE PROPERTIES
            StringBuilder sql = new StringBuilder(
                "SELECT id, title, rent, location, type, image " +
                "FROM properties WHERE status = 'AVAILABLE' "
            );

            List<Object> params = new ArrayList<>();

            // 🔍 Search filter
            if (keyword != null && !keyword.trim().isEmpty()) {
                sql.append("AND (title LIKE ? OR location LIKE ? OR type LIKE ?) ");
                String k = "%" + keyword.trim() + "%";
                params.add(k);
                params.add(k);
                params.add(k);
            }

            // 💰 Min rent
            if (minRent != null) {
                sql.append("AND rent >= ? ");
                params.add(minRent);
            }

            // 💰 Max rent
            if (maxRent != null) {
                sql.append("AND rent <= ? ");
                params.add(maxRent);
            }

            sql.append("ORDER BY id DESC");

            PreparedStatement ps = con.prepareStatement(sql.toString());

            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> p = new HashMap<>();
                p.put("id", rs.getInt("id"));
                p.put("title", rs.getString("title"));
                p.put("rent", rs.getDouble("rent"));
                p.put("location", rs.getString("location"));
                p.put("type", rs.getString("type"));
                p.put("image", rs.getString("image"));
                properties.add(p);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // Send data to JSP
        request.setAttribute("properties", properties);
        request.setAttribute("search", keyword);
        request.setAttribute("minRent", minRentStr);
        request.setAttribute("maxRent", maxRentStr);

        request.getRequestDispatcher("properties.jsp")
               .forward(request, response);
    }
}
