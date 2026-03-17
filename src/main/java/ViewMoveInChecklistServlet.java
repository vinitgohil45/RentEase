import property.ChecklistItem;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/moveInChecklist")
public class ViewMoveInChecklistServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int bookingId = Integer.parseInt(req.getParameter("bookingId"));

        List<ChecklistItem> checklist = new ArrayList<>();

        // 🔥 NEW: Progress tracking variables
        int totalItems = 0;
        int completedItems = 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection()) {

                PreparedStatement ps = con.prepareStatement(
                        "SELECT id, item_name, status " +
                                "FROM move_in_checklist WHERE booking_id=?");

                ps.setInt(1, bookingId);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    ChecklistItem item = new ChecklistItem();
                    item.setId(rs.getInt("id"));
                    item.setItemName(rs.getString("item_name"));
                    item.setStatus(rs.getString("status"));

                    checklist.add(item);

                    // 🔥 NEW: Count totals
                    totalItems++;
                    if ("COMPLETED".equalsIgnoreCase(rs.getString("status"))) {
                        completedItems++;
                    }
                }
            }

            // 🔥 NEW: Calculate progress percentage
            int progressPercent = 0;
            if (totalItems > 0) {
                progressPercent = (completedItems * 100) / totalItems;
            }

            // Existing attributes
            req.setAttribute("checklist", checklist);
            req.setAttribute("bookingId", bookingId);

            // 🔥 NEW: Progress attributes
            req.setAttribute("totalItems", totalItems);
            req.setAttribute("completedItems", completedItems);
            req.setAttribute("progressPercent", progressPercent);

            RequestDispatcher rd = req.getRequestDispatcher("moveInChecklist.jsp");
            rd.forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
