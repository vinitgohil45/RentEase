import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/requestBooking")
public class RequestBookingServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/rentaldb?serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String tenantEmail = (String) session.getAttribute("userEmail");
        int propertyId = Integer.parseInt(req.getParameter("propertyId"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection()) {

                PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO booking_requests (property_id, tenant_email, landlord_email, status) " +
                                "SELECT id, ?, landlord_email, 'PENDING' FROM properties WHERE id=?");

                ps.setString(1, tenantEmail);
                ps.setInt(2, propertyId);
                ps.executeUpdate();
            }

            resp.sendRedirect("details.jsp?id=" + propertyId);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
