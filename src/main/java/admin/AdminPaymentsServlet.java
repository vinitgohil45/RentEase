package admin;

import property.Payment;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/admin/payments")
public class AdminPaymentsServlet extends HttpServlet {

    private static final String JDBC_URL =
            "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // 🔐 ADMIN SECURITY
        if (session == null || !"admin".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        List<Payment> payments = new ArrayList<>();

        String sql =
            "SELECT rp.payment_date, rp.payment_month, rp.amount, rp.payment_method, " +
            "p.id AS property_id, p.title AS property_title, " +
            "t.fullname AS tenant_name, t.email AS tenant_email, " +
            "l.fullname AS landlord_name, l.email AS landlord_email " +
            "FROM rent_payments rp " +
            "JOIN properties p ON rp.property_id = p.id " +
            "JOIN users t ON rp.tenant_email = t.email " +
            "JOIN users l ON p.landlord_email = l.email " +
            "ORDER BY rp.payment_date DESC";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Payment p = new Payment();

                    p.setPaymentDate(rs.getTimestamp("payment_date"));
                    p.setPaymentMonth(rs.getString("payment_month"));
                    p.setAmount(rs.getDouble("amount"));
                    p.setPaymentMethod(rs.getString("payment_method"));

                    p.setPropertyId(rs.getInt("property_id"));
                    p.setPropertyTitle(rs.getString("property_title"));

                    p.setTenantName(rs.getString("tenant_name"));
                    p.setTenantEmail(rs.getString("tenant_email"));

                    p.setLandlordName(rs.getString("landlord_name"));
                    p.setLandlordEmail(rs.getString("landlord_email"));

                    payments.add(p);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("payments", payments);
        request.getRequestDispatcher("/admin/admin-payments.jsp")
               .forward(request, response);
    }
}
