import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/analytics")
public class AnalyticsServlet extends HttpServlet {

    private static final String JDBC_URL =
        "jdbc:mysql://localhost:3306/rentaldb?serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String role = (String) session.getAttribute("role");
        if (!"landlord".equalsIgnoreCase(role)) {
            resp.sendRedirect("unauthorized.jsp");
            return;
        }

        String email = (String) session.getAttribute("userEmail");

        int total = 0;
        int available = 0;
        int rented = 0;
        int occupancy = 0;
        double avgRent = 0;
        String topLocation = "N/A";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = utils.DBConfig.getConnection();

            // TOTAL
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT COUNT(*) FROM properties WHERE landlord_email=?");
            ps1.setString(1, email);
            ResultSet rs1 = ps1.executeQuery();
            if (rs1.next()) total = rs1.getInt(1);

            // AVAILABLE
            PreparedStatement ps2 = con.prepareStatement(
                "SELECT COUNT(*) FROM properties WHERE landlord_email=? AND status='AVAILABLE'");
            ps2.setString(1, email);
            ResultSet rs2 = ps2.executeQuery();
            if (rs2.next()) available = rs2.getInt(1);

            // RENTED
            PreparedStatement ps3 = con.prepareStatement(
                "SELECT COUNT(*) FROM properties WHERE landlord_email=? AND status='RENTED'");
            ps3.setString(1, email);
            ResultSet rs3 = ps3.executeQuery();
            if (rs3.next()) rented = rs3.getInt(1);

         // AVG RENT
            PreparedStatement ps4 = con.prepareStatement(
                "SELECT AVG(rent) FROM properties WHERE landlord_email=?");
            ps4.setString(1, email);
            ResultSet rs4 = ps4.executeQuery();

            if (rs4.next()) avgRent = (int) rs4.getDouble(1);

            // TOP LOCATION
            PreparedStatement ps5 = con.prepareStatement(
                "SELECT location, COUNT(*) c FROM properties " +
                "WHERE landlord_email=? GROUP BY location ORDER BY c DESC LIMIT 1");
            ps5.setString(1, email);
            ResultSet rs5 = ps5.executeQuery();
            if (rs5.next()) topLocation = rs5.getString("location");

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // ✅ OCCUPANCY CALCULATION (SAFE)
        occupancy = (total == 0) ? 0 : (rented * 100) / total;

        // SEND TO JSP
        req.setAttribute("total", total);
        req.setAttribute("available", available);
        req.setAttribute("rented", rented);
        req.setAttribute("avgRent", avgRent);
        req.setAttribute("topLocation", topLocation);
        req.setAttribute("occupancy", occupancy);

        req.getRequestDispatcher("analytics.jsp").forward(req, resp);
    }
}
