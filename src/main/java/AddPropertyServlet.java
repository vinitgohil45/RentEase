import java.io.File;
import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddPropertyServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, // 1MB
        maxFileSize = 10 * 1024 * 1024, // 10MB
        maxRequestSize = 50 * 1024 * 1024 // 50MB
)
public class AddPropertyServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit"; // XAMPP default

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String title = request.getParameter("title");
        String rentStr = request.getParameter("price");
        String location = request.getParameter("location");
        String type = request.getParameter("type");
        String description = request.getParameter("description");
        String[] amenities = request.getParameterValues("amenities[]");

        /* ================= BASIC VALIDATION ================= */

        if (title == null || title.trim().isEmpty() || rentStr == null || rentStr.trim().isEmpty()) {
            response.sendRedirect("add-property.jsp?error=invalid");
            return;
        }

        double rent;
        try {
            rent = Double.parseDouble(rentStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("add-property.jsp?error=price");
            return;
        }

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String landlordEmail = (String) session.getAttribute("userEmail");

        /* ================= FILE UPLOAD PATH ================= */

        // ✅ SAVE TO PERSISTENT EXTERNAL DIRECTORY
        // Must match ImageServlet's UPLOAD_DIR + "uploads" if DB stores
        // "uploads/filename"
        String uploadPath = "C:/rentease_uploads/uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists())
            uploadDir.mkdirs();

        try {
            /* 🔴 REQUIRED: LOAD MYSQL DRIVER */
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = utils.DBConfig.getConnection()) {

                String insertSQL = "INSERT INTO properties " +
                        "(title, rent, location, type, description, image, landlord_email, status, listing_date) " +
                        "VALUES (?, ?, ?, ?, ?, ?, ?, 'AVAILABLE', CURDATE())";

                PreparedStatement ps = con.prepareStatement(
                        insertSQL, Statement.RETURN_GENERATED_KEYS);

                ps.setString(1, title);
                ps.setDouble(2, rent);
                ps.setString(3, location);
                ps.setString(4, type);
                ps.setString(5, description);
                ps.setString(6, ""); // temporary cover image
                ps.setString(7, landlordEmail);

                ps.executeUpdate();

                ResultSet rs = ps.getGeneratedKeys();
                if (!rs.next()) {
                    throw new SQLException("Failed to get property ID");
                }
                int propertyId = rs.getInt(1);

                /* 2️⃣ INSERT PROPERTY IMAGES */
                PreparedStatement imgPS = con.prepareStatement(
                        "INSERT INTO property_images(property_id, image_path) VALUES (?, ?)");

                String coverImage = "";

                for (Part part : request.getParts()) {
                    if ("images".equals(part.getName()) && part.getSize() > 0) {

                        String fileName = System.currentTimeMillis() + "_" +
                                part.getSubmittedFileName().replaceAll("\\s+", "_");

                        part.write(uploadPath + File.separator + fileName);

                        String dbPath = "uploads/" + fileName;

                        imgPS.setInt(1, propertyId);
                        imgPS.setString(2, dbPath);
                        imgPS.executeUpdate();

                        if (coverImage.isEmpty()) {
                            coverImage = dbPath; // first image = cover
                        }
                    }
                }

                /* 3️⃣ UPDATE COVER IMAGE */
                if (!coverImage.isEmpty()) {
                    PreparedStatement updateCover = con.prepareStatement(
                            "UPDATE properties SET image=? WHERE id=?");
                    updateCover.setString(1, coverImage);
                    updateCover.setInt(2, propertyId);
                    updateCover.executeUpdate();
                }

                /* 4️⃣ INSERT AMENITIES */
                if (amenities != null && amenities.length > 0) {
                    PreparedStatement aPS = con.prepareStatement(
                            "INSERT INTO property_amenities(property_id, amenity) VALUES (?, ?)");
                    for (String amenity : amenities) {
                        aPS.setInt(1, propertyId);
                        aPS.setString(2, amenity);
                        aPS.executeUpdate();
                    }
                }
            }

            response.sendRedirect("myListings");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}
