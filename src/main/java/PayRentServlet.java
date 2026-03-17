import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLIntegrityConstraintViolationException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/pay-rent")
public class PayRentServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"tenant".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        request.getRequestDispatcher("/pay-rent.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"tenant".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String tenantEmail = (String) session.getAttribute("userEmail");
        int propertyId = Integer.parseInt(request.getParameter("propertyId"));
        double amount = Double.parseDouble(request.getParameter("amount"));
        String paymentMethod = request.getParameter("paymentMethod");
        String paymentMonth = request.getParameter("paymentMonth");

        String sql = "INSERT INTO rent_payments " +
                "(property_id, tenant_email, amount, payment_method, payment_month) " +
                "VALUES (?, ?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection();
                    PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, propertyId);
                ps.setString(2, tenantEmail);
                ps.setDouble(3, amount);
                ps.setString(4, paymentMethod);
                ps.setString(5, paymentMonth);

                ps.executeUpdate();

                // ✅ Update booking status (ONLY if currently APPROVED)
                // We should not regress status if it is already PAID, RENTED, or
                // MOVE_IN_COMPLETED.
                String updateBooking = "UPDATE booking_requests SET status='PAID' WHERE property_id=? AND tenant_email=? AND status='APPROVED'";
                try (PreparedStatement ps2 = con.prepareStatement(updateBooking)) {
                    ps2.setInt(1, propertyId);
                    ps2.setString(2, tenantEmail);
                    ps2.executeUpdate();
                }
            }

            // ✅ SUCCESS
            response.sendRedirect(
                    request.getContextPath() + "/payment-history.jsp?payment=success");

        } catch (SQLIntegrityConstraintViolationException e) {

            // ✅ DUPLICATE MONTH – redirect WITH DATA
            response.sendRedirect(
                    request.getContextPath() +
                            "/pay-rent.jsp?error=already_paid" +
                            "&propertyId=" + propertyId +
                            "&amount=" + amount);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Rent payment failed", e);
        }
    }
}
