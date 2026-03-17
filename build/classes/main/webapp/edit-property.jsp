<%@ page contentType="text/html; charset=UTF-8" %>
    <%@ page import="java.sql.*, java.util.*" %>
        <%@ page session="true" %>

            <% String userEmail=(String) session.getAttribute("userEmail"); String role=(String)
                session.getAttribute("role"); if (userEmail==null || !"landlord".equalsIgnoreCase(role)) {
                response.sendRedirect("login.jsp"); return; } String idParam=request.getParameter("id"); if
                (idParam==null) { response.sendRedirect("myListings"); return; } int
                propertyId=Integer.parseInt(idParam); String
                JDBC_URL="jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"
                ; String DB_USER="root" ; String DB_PASS="vinit" ; String title="" , location="" , type="" ,
                description="" ; double rent=0; List<String> currentAmenities = new ArrayList<>();
                    List<Map<String,String>> existingImages = new ArrayList<>();

                            Class.forName("com.mysql.cj.jdbc.Driver");

                            try (Connection con = utils.DBConfig.getConnection()) {

                            /* VERIFY OWNER + FETCH PROPERTY */
                            PreparedStatement ps = con.prepareStatement(
                            "SELECT * FROM properties WHERE id=? AND landlord_email=?"
                            );
                            ps.setInt(1, propertyId);
                            ps.setString(2, userEmail);
                            ResultSet rs = ps.executeQuery();

                            if (!rs.next()) {
                            response.sendRedirect("myListings");
                            return;
                            }

                            title = rs.getString("title");
                            rent = rs.getDouble("rent");
                            location = rs.getString("location");
                            type = rs.getString("type");
                            description = rs.getString("description");

                            /* FETCH AMENITIES */
                            PreparedStatement ap = con.prepareStatement(
                            "SELECT amenity FROM property_amenities WHERE property_id=?"
                            );
                            ap.setInt(1, propertyId);
                            ResultSet ar = ap.executeQuery();
                            while (ar.next()) {
                            currentAmenities.add(ar.getString("amenity"));
                            }

                            /* FETCH IMAGES */
                            PreparedStatement ip = con.prepareStatement(
                            "SELECT id, image_path FROM property_images WHERE property_id=?"
                            );
                            ip.setInt(1, propertyId);
                            ResultSet ir = ip.executeQuery();

                            while (ir.next()) {
                            Map<String,String> img = new HashMap<>();
                                    img.put("id", String.valueOf(ir.getInt("id")));
                                    img.put("path", ir.getString("image_path"));
                                    existingImages.add(img);
                                    }
                                    }
                                    %>

                                    <!DOCTYPE html>
                                    <html lang="en">

                                    <head>
                                        <meta charset="UTF-8">
                                        <title>Edit Property | RentEase</title>
                                        <meta name="viewport" content="width=device-width, initial-scale=1">

                                        <link
                                            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                                            rel="stylesheet">
                                        <link
                                            href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
                                            rel="stylesheet">

                                        <style>
                                            body {
                                                background: #f8f9fa
                                            }

                                            .form-card {
                                                max-width: 800px;
                                                margin: 50px auto;
                                                background: #fff;
                                                padding: 40px;
                                                border-radius: 20px;
                                                box-shadow: 0 10px 30px rgba(0, 0, 0, .1);
                                            }
                                        </style>
                                    </head>

                                    <body>

                                        <jsp:include page="navbar.jsp" />

                                        <div class="container">
                                            <div class="form-card">

                                                <h3 class="mb-4 fw-bold text-center">Edit Property</h3>

                                                <form action="<%=request.getContextPath()%>/EditPropertyServlet"
                                                    method="post" enctype="multipart/form-data">

                                                    <input type="hidden" name="propertyId" value="<%=propertyId%>">

                                                    <!-- TITLE -->
                                                    <div class="mb-3">
                                                        <label class="form-label">Property Title</label>
                                                        <input type="text" name="title" class="form-control"
                                                            value="<%=title%>" required>
                                                    </div>

                                                    <!-- RENT + TYPE -->
                                                    <div class="row g-3 mb-3">
                                                        <div class="col-md-6">
                                                            <label class="form-label">Rent (₹/month)</label>
                                                            <input type="number" name="rent" class="form-control"
                                                                value="<%=(long)rent%>" required>
                                                        </div>

                                                        <div class="col-md-6">
    <label class="form-label fw-semibold">Property Type</label>
    <select name="type" class="form-select" required>
      <option value="">Select Type</option>
      <option>1RK</option>
      <option>1BHK</option>
      <option>2BHK</option>
      <option>3BHK</option>
      <option>Studio</option>
      <option>Independent House</option>
     
    </select>
  </div>
</div>


                                                    <!-- LOCATION -->
                                                    <div class="mb-3">
                                                        <label class="form-label">Location</label>
                                                        <input type="text" name="location" class="form-control"
                                                            value="<%=location%>" required>
                                                    </div>

                                                    <!-- DESCRIPTION -->
                                                    <div class="mb-3">
                                                        <label class="form-label">Description</label>
                                                        <textarea name="description" class="form-control" rows="4"
                                                            required><%=description%></textarea>
                                                    </div>

                                                    <!-- AMENITIES -->
                                                    <div class="mb-3">
                                                        <label class="form-label d-block">Amenities</label>
                                                        <div class="btn-group flex-wrap" role="group">
                                                            <% String[]
                                                                allAmenities={"WiFi","AC","Parking","Gym","Pool","Furnished"};
                                                                for(String am : allAmenities){ boolean
                                                                hasIt=currentAmenities.contains(am); String
                                                                safeId=am.replaceAll("\\s+",""); %>
                                                                <input type="checkbox" class="btn-check"
                                                                    name="amenities[]" value="<%=am%>"
                                                                    id="am_<%=safeId%>" <%=hasIt?"checked":""%>>
                                                                <label class="btn btn-outline-primary"
                                                                    for="am_<%=safeId%>">
                                                                    <%=am%>
                                                                </label>
                                                                <% } %>
                                                        </div>
                                                    </div>

                                                    <!-- EXISTING IMAGES -->
                           <% if (!existingImages.isEmpty()) { %>
<div class="mb-3">
    <label class="form-label d-block">Existing Images (Check to Delete)</label>
    <div class="row g-2">

        <% for (Map<String,String> img : existingImages) {
            String path = img.get("path");
            String src = request.getContextPath() + "/image?name=" + path;
        %>

        <div class="col-4 col-sm-3 position-relative">
            <img src="<%= src %>"
                 class="img-thumbnail w-100"
                 style="height:80px;object-fit:cover">

            <div class="form-check position-absolute top-0 end-0 m-1">
                <input type="checkbox"
                       class="form-check-input"
                       name="deleteImageIds"
                       value="<%= img.get("id") %>">
            </div>
        </div>

        <% } %>
    </div>
</div>
<% } %>


                                                            <!-- ADD IMAGES -->
                                                            <div class="mb-4">
                                                                <label class="form-label">Add New Images</label>
                                                                <input type="file" name="images" class="form-control"
                                                                    multiple accept="image/*">
                                                                <div class="form-text">New images will be added to
                                                                    existing gallery.</div>
                                                            </div>

                                                            <div class="d-grid">
                                                                <button type="submit"
                                                                    class="btn btn-primary btn-lg">Update
                                                                    Property</button>
                                                            </div>

                                                </form>
                                            </div>
                                        </div>

                                        <script
                                            src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                                    </body>

                                    </html>