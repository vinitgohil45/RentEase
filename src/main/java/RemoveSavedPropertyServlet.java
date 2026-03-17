import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;


@WebServlet("/removeSaved")
public class RemoveSavedPropertyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);
        if (session == null) return;

        String email = (String) session.getAttribute("userEmail");
        int propertyId = Integer.parseInt(request.getParameter("propertyId"));

        try {
            Connection con = utils.DBConfig.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM saved_properties WHERE user_email=? AND property_id=?"
            );
            ps.setString(1, email);
            ps.setInt(2, propertyId);
            ps.executeUpdate();

            con.close();
            response.sendRedirect(request.getHeader("referer"));

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
