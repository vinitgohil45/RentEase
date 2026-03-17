import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/markAvailable")
public class MarkAvailableServlet extends HttpServlet {

    private static final String JDBC_URL =
        "jdbc:mysql://localhost:3306/rentaldb?serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String landlordEmail = (String) session.getAttribute("userEmail");
        int propertyId = Integer.parseInt(request.getParameter("propertyId"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = utils.DBConfig.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE properties SET status='AVAILABLE' WHERE id=? AND landlord_email=?"
            );
            ps.setInt(1, propertyId);
            ps.setString(2, landlordEmail);
            ps.executeUpdate();

            ps.close();
            con.close();

            response.sendRedirect("myListings");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
