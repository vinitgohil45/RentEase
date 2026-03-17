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

@WebServlet("/admin/properties")
public class AdminPropertiesServlet extends HttpServlet {

    private static final String JDBC_URL =
            "jdbc:mysql://localhost:3306/rentaldb"
          + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";

    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, String>> properties = new ArrayList<>();

        String sql = "SELECT id, title, location, rent, status FROM properties";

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
                    p.put("status", rs.getString("status"));
                    properties.add(p);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException(e);
        }

        request.setAttribute("properties", properties);
        request.getRequestDispatcher("/admin/properties.jsp").forward(request, response);
    }
}
