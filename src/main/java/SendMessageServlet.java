import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SendMessageServlet")
public class SendMessageServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String from = (String) session.getAttribute("userEmail");
        String to = request.getParameter("to");
        String msg = request.getParameter("message");

        int propertyId = Integer.parseInt(request.getParameter("propertyId"));

        if (msg == null || msg.trim().isEmpty()) {
            response.sendRedirect("chat.jsp?propertyId="+propertyId+"&to="+to);
            return;
        }

        try (Connection con = utils.DBConfig.getConnection()) {

        	PreparedStatement ps = con.prepareStatement(
        			 "INSERT INTO messages (property_id, sender_email, receiver_email, message, seen) " +
        			 "VALUES (?, ?, ?, ?, FALSE)"
        			);

        
            ps.setInt(1, propertyId);
            ps.setString(2, from);
            ps.setString(3, to);
            ps.setString(4, msg);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("chat.jsp?propertyId="+propertyId+"&to="+to);
    }
}
