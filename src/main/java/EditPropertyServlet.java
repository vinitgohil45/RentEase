import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.*;
import java.util.Collection;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/EditPropertyServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 50
)
public class EditPropertyServlet extends HttpServlet {

    private static final String BASE_DIR = "C:/rentease_uploads";
    private static final String UPLOAD_DIR = BASE_DIR + "/uploads";

    private static final String JDBC_URL =
        "jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "vinit";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userEmail = (String) request.getSession().getAttribute("userEmail");
        if (userEmail == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int propertyId;
        try {
            propertyId = Integer.parseInt(request.getParameter("propertyId"));
        } catch (Exception e) {
            response.sendRedirect("myListings");
            return;
        }

        String title = request.getParameter("title");
        String location = request.getParameter("location");
        String type = request.getParameter("type");
        String description = request.getParameter("description");
        double rent = Double.parseDouble(request.getParameter("rent"));
        String[] amenities = request.getParameterValues("amenities[]");

        try (Connection conn = utils.DBConfig.getConnection()) {

            // 🔐 Verify owner
            PreparedStatement chk = conn.prepareStatement(
                "SELECT id FROM properties WHERE id=? AND landlord_email=?"
            );
            chk.setInt(1, propertyId);
            chk.setString(2, userEmail);
            if (!chk.executeQuery().next()) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }

            // 🔄 Update property
            PreparedStatement upd = conn.prepareStatement(
                "UPDATE properties SET title=?, location=?, rent=?, type=?, description=? WHERE id=?"
            );
            upd.setString(1, title);
            upd.setString(2, location);
            upd.setDouble(3, rent);
            upd.setString(4, type);
            upd.setString(5, description);
            upd.setInt(6, propertyId);
            upd.executeUpdate();

            // 🔄 Amenities
            PreparedStatement delAm = conn.prepareStatement(
                "DELETE FROM property_amenities WHERE property_id=?"
            );
            delAm.setInt(1, propertyId);
            delAm.executeUpdate();

            if (amenities != null) {
                PreparedStatement insAm = conn.prepareStatement(
                    "INSERT INTO property_amenities (property_id, amenity) VALUES (?,?)"
                );
                for (String am : amenities) {
                    insAm.setInt(1, propertyId);
                    insAm.setString(2, am);
                    insAm.addBatch();
                }
                insAm.executeBatch();
            }

            // 🗑️ DELETE IMAGES (DB + FILE)
            String[] deleteImageIds = request.getParameterValues("deleteImageIds");
            if (deleteImageIds != null) {

                PreparedStatement getImg = conn.prepareStatement(
                    "SELECT image_path FROM property_images WHERE id=?"
                );
                PreparedStatement delImg = conn.prepareStatement(
                    "DELETE FROM property_images WHERE id=?"
                );

                for (String idStr : deleteImageIds) {
                    int imgId = Integer.parseInt(idStr);

                    getImg.setInt(1, imgId);
                    ResultSet rs = getImg.executeQuery();
                    if (rs.next()) {
                        String path = rs.getString("image_path");
                        if (path != null && path.startsWith("uploads/")) {
                            File f = new File(BASE_DIR, path);
                            if (f.exists()) f.delete();
                        }
                    }

                    delImg.setInt(1, imgId);
                    delImg.executeUpdate();
                }
            }

            // ⬆️ UPLOAD NEW IMAGES
            File uploadDir = new File(UPLOAD_DIR);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            for (Part part : request.getParts()) {
                if ("images".equals(part.getName()) && part.getSize() > 0) {
                    String fileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
                    String unique = System.currentTimeMillis() + "_" + fileName;
                    part.write(UPLOAD_DIR + File.separator + unique);

                    PreparedStatement insImg = conn.prepareStatement(
                        "INSERT INTO property_images (property_id, image_path) VALUES (?,?)"
                    );
                    insImg.setInt(1, propertyId);
                    insImg.setString(2, "uploads/" + unique);
                    insImg.executeUpdate();
                }
            }

            response.sendRedirect("myListings");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Edit failed");
        }
    }
}
