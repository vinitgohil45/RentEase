import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/updateBookingStatus")
public class UpdateBookingStatusServlet extends HttpServlet {

    private static final String JDBC_URL =
        "jdbc:mysql://localhost:3306/rentaldb?serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        int bookingId = Integer.parseInt(req.getParameter("id"));
        String status = req.getParameter("status");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection()) {

                /* 1️⃣ Update booking status */
                PreparedStatement ps = con.prepareStatement(
                    "UPDATE booking_requests SET status=? WHERE id=?"
                );
                ps.setString(1, status);
                ps.setInt(2, bookingId);
                ps.executeUpdate();

                /* 2️⃣ If APPROVED → mark property as RENTED */
                if ("APPROVED".equalsIgnoreCase(status)) {

                    PreparedStatement ps2 = con.prepareStatement(
                        "UPDATE properties SET status='RENTED' " +
                        "WHERE id=(SELECT property_id FROM booking_requests WHERE id=?)"
                    );
                    ps2.setInt(1, bookingId);
                    ps2.executeUpdate();

                    /* 3️⃣ AUTO-CREATE MOVE-IN CHECKLIST */
                    String[] checklistItems = {
                        "Agreement Signed",
                        "Security Deposit Paid",
                        "First Month Rent Paid",
                        "Electricity Meter Reading",
                        "Keys Received"
                    };

                    PreparedStatement ps3 = con.prepareStatement(
                        "INSERT INTO move_in_checklist (booking_id, item_name, status) " +
                        "VALUES (?, ?, 'PENDING')"
                    );

                    for (String item : checklistItems) {
                        ps3.setInt(1, bookingId);
                        ps3.setString(2, item);
                        ps3.executeUpdate();
                    }
                }
            }

            resp.sendRedirect("bookingRequests");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
