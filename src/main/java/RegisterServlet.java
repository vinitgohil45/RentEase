import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String fullname = request.getParameter("fullname");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String password = request.getParameter("password");
		String role = request.getParameter("role");

		String url = "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true";
		String user = "root";
		String pass = "vinit";

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = utils.DBConfig.getConnection();

			String sql = "INSERT INTO users (fullname, email, phone, password, role) VALUES (?, ?, ?, ?, ?)";
			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, fullname);
			ps.setString(2, email);
			ps.setString(3, phone);
			ps.setString(4, password);
			ps.setString(5, role);

			ps.executeUpdate();

			con.close();

			response.sendRedirect("login.jsp");

		} catch (SQLIntegrityConstraintViolationException e) {
			response.getWriter().println("Email already exists");
		} catch (Exception e) {
			e.printStackTrace();
			response.getWriter().println("Registration failed: " + e.getMessage());
		}
	}
}
