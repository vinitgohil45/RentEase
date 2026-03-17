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
import javax.servlet.http.HttpSession;

@WebServlet("/login")   // ✅ CLEAN & STANDARD
public class LoginServlet extends HttpServlet {

    private static final String JDBC_URL =
            "jdbc:mysql://localhost:3306/rentaldb"
          + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";

    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null || email.isEmpty() || password.isEmpty()) {
            response.sendRedirect("login.jsp?error=missing");
            return;
        }

        String sql = "SELECT fullname, role, password FROM users WHERE email=?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, email);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        String dbPass = rs.getString("password");
                        String role = rs.getString("role");
                        String fullname = rs.getString("fullname");

                        if (password.equals(dbPass)) {

                            HttpSession session = request.getSession(true);
                            session.setAttribute("userEmail", email);
                            session.setAttribute("fullname", fullname);
                            session.setAttribute("role", role);

                            // ✅ ROLE BASED REDIRECT (FINAL)
                            if ("admin".equalsIgnoreCase(role)) {
                                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
                            } else if ("landlord".equalsIgnoreCase(role)) {
                                response.sendRedirect(request.getContextPath() + "/dashboard");
                            } else {
                                response.sendRedirect(request.getContextPath() + "/properties");
                            }
                            return;
                        }
                    }
                }
            }

            response.sendRedirect("login.jsp?error=invalid");

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException(e);
        }
    }
}
