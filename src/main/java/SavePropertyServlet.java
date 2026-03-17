import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/saveProperty")
public class SavePropertyServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String email = (String) session.getAttribute("userEmail");

        String propertyIdStr = request.getParameter("propertyId");
        if (propertyIdStr == null) {
            response.sendRedirect("properties");
            return;
        }

        int propertyId = Integer.parseInt(propertyIdStr);

        String JDBC_URL = "jdbc:mysql://localhost:3306/rentaldb?serverTimezone=Asia/Kolkata";
        String DB_USER = "root";
        String DB_PASS = "vinit";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection();
                 PreparedStatement ps = con.prepareStatement(
                     "INSERT IGNORE INTO saved_properties (user_email, property_id) VALUES (?, ?)"
                 )) {

                ps.setString(1, email);
                ps.setInt(2, propertyId);
                ps.executeUpdate();
            }

            // 🔁 Redirect back to same page
            response.sendRedirect(request.getHeader("referer"));

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
