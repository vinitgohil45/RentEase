package property;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private static final String JDBC_URL =
        "jdbc:mysql://localhost:3306/rentaldb?serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // 🔒 NOT LOGGED IN
        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String role = (String) session.getAttribute("role");
        String userEmail = (String) session.getAttribute("userEmail");

        request.setAttribute("role", role);

        Integer approvedBookingId = null;
        Boolean moveInCompleted = false;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection()) {

                /* ================= TENANT ================= */
                if ("tenant".equalsIgnoreCase(role)) {

                    PreparedStatement ps = con.prepareStatement(
                        "SELECT id FROM booking_requests " +
                        "WHERE tenant_email = ? " +
                        "AND status IN ('APPROVED','MOVE_IN_COMPLETED') " +
                        "ORDER BY id DESC LIMIT 1"
                    );
                    ps.setString(1, userEmail);

                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
                        approvedBookingId = rs.getInt("id");
                    }
                }

                /* ================= LANDLORD ================= */
                if ("landlord".equalsIgnoreCase(role)) {

                    PreparedStatement ps = con.prepareStatement(
                        "SELECT COUNT(*) FROM booking_requests " +
                        "WHERE landlord_email = ? " +
                        "AND status = 'MOVE_IN_COMPLETED'"
                    );
                    ps.setString(1, userEmail);

                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
                        moveInCompleted = rs.getInt(1) > 0;
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        /* ================= OVERRIDE FROM REDIRECT FLAG ================= */
        boolean completed =
            "true".equals(request.getParameter("completed"));

        if (completed) {
            moveInCompleted = true;
        }

        /* ================= SEND TO JSP ================= */
        request.setAttribute("approvedBookingId", approvedBookingId);
        request.setAttribute("moveInCompleted", moveInCompleted);

        request.getRequestDispatcher("dashboard.jsp")
               .forward(request, response);
    }
}
