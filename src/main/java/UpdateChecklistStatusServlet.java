import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/updateChecklistStatus")
public class UpdateChecklistStatusServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int checklistId = Integer.parseInt(req.getParameter("checklistId"));
        int bookingId = Integer.parseInt(req.getParameter("bookingId"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection()) {

                /* 1️⃣ Mark checklist item as COMPLETED */
                PreparedStatement ps1 = con.prepareStatement(
                        "UPDATE move_in_checklist SET status = 'COMPLETED' WHERE id = ?");
                ps1.setInt(1, checklistId);
                ps1.executeUpdate();

                /* 2️⃣ Check if any checklist items are still pending */
                PreparedStatement ps2 = con.prepareStatement(
                        "SELECT COUNT(*) FROM move_in_checklist " +
                                "WHERE booking_id = ? AND status != 'COMPLETED'");
                ps2.setInt(1, bookingId);
                ResultSet rs = ps2.executeQuery();

                // Removed automatic booking status update and notification.
                // Completion is now handled explicitly by CompleteMoveInServlet.
            }

            /* 6️⃣ Redirect back to checklist */
            resp.sendRedirect("moveInChecklist?bookingId=" + bookingId);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
