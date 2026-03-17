package property;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/completeMoveIn")
public class CompleteMoveInServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String bookingIdStr = request.getParameter("bookingId");

        // ✅ SAFETY CHECK
        if (bookingIdStr == null || bookingIdStr.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing booking ID");
            return;
        }

        int bookingId = Integer.parseInt(bookingIdStr);

        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = utils.DBConfig.getConnection();
            con.setAutoCommit(false); // 🔒 TRANSACTION START

            int propertyId;
            String landlordEmail;

            /* ================= 1️⃣ FETCH PROPERTY + LANDLORD ================= */
            try (PreparedStatement ps1 = con.prepareStatement(
                    "SELECT property_id, landlord_email " +
                            "FROM booking_requests WHERE id=?")) {

                ps1.setInt(1, bookingId);

                try (ResultSet rs = ps1.executeQuery()) {
                    if (!rs.next()) {
                        throw new Exception("Invalid booking ID");
                    }
                    propertyId = rs.getInt("property_id");
                    landlordEmail = rs.getString("landlord_email");
                }
            }

            /* ================= 2️⃣ UPDATE BOOKING STATUS ================= */
            try (PreparedStatement ps2 = con.prepareStatement(
                    "UPDATE booking_requests " +
                            "SET status='MOVE_IN_COMPLETED' WHERE id=?")) {

                ps2.setInt(1, bookingId);
                ps2.executeUpdate();
            }

            /* ================= 3️⃣ UPDATE PROPERTY STATUS ================= */
            try (PreparedStatement ps3 = con.prepareStatement(
                    "UPDATE properties " +
                            "SET availability_status='OCCUPIED' WHERE id=?")) {

                ps3.setInt(1, propertyId);
                ps3.executeUpdate();
            }

            /* ================= 4️⃣ NOTIFY LANDLORD ================= */
            if (landlordEmail != null && !landlordEmail.isEmpty()) {
                try (PreparedStatement ps4 = con.prepareStatement(
                        "INSERT INTO notifications (user_email, message) VALUES (?, ?)")) {

                    ps4.setString(1, landlordEmail);
                    ps4.setString(
                            2,
                            "Tenant has successfully completed move-in for your property.");
                    ps4.executeUpdate();
                }
            }

            con.commit(); // ✅ SUCCESS

            /* ================= 5️⃣ REDIRECT TENANT ================= */
            response.sendRedirect(
                    request.getContextPath() + "/dashboard?completed=true");

        } catch (Exception e) {
            if (con != null) {
                try {
                    con.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Move-in completion failed");
        } finally {
            if (con != null) {
                try {
                    con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}
