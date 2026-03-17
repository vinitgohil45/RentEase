<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true" %>
  <%@ page import="java.util.*" %>

    <% String email=(String) session.getAttribute("userEmail"); String role=(String) session.getAttribute("role"); if
      (email==null || !"landlord".equalsIgnoreCase(role)) { response.sendRedirect(request.getContextPath()
      + "/login.jsp" ); return; } /* ✅ SAFE ATTRIBUTE READ */ Object obj=request.getAttribute("properties");
      List<Map<String,Object>> props = null;

      if (obj instanceof List) {
      props = (List<Map<String,Object>>) obj;
        }
        %>

        <!doctype html>
        <html lang="en">

        <head>
          <meta charset="utf-8" />
          <title>My Listings | RentEase</title>

          <meta name="viewport" content="width=device-width, initial-scale=1">

          <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
          <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

          <style>
            body {
              background:
                linear-gradient(rgba(0, 0, 0, .55), rgba(0, 0, 0, .55)),
                url("https://images.unsplash.com/photo-1568605114967-8130f3a36994") center/cover fixed;
              font-family: 'Segoe UI', system-ui, sans-serif;
            }

            .hero {
              padding: 80px 20px 60px;
              text-align: center;
              color: #fff;
            }

            .hero h2 {
              font-weight: 800
            }

            .glass {
              background: rgba(255, 255, 255, .92);
              backdrop-filter: blur(18px);
              border-radius: 22px;
              box-shadow: 0 30px 60px rgba(0, 0, 0, .25);
            }

            .property-card {
              border: none;
              border-radius: 18px;
              overflow: hidden;
              transition: .3s ease;
            }

            .property-card:hover {
              transform: translateY(-8px);
              box-shadow: 0 30px 60px rgba(0, 0, 0, .25);
            }

            .img-wrapper {
              height: 220px;
              background: #f1f5f9;
            }

            .property-img {
              width: 100%;
              height: 100%;
              object-fit: cover;
            }

            .price-text {
              font-weight: 700;
              color: #16a34a;
            }

            .badge-status {
              font-size: 12px;
              padding: 6px 14px;
              border-radius: 20px;
            }

            .btn {
              border-radius: 14px
            }

            .action-btn {
              font-size: .85rem
            }
          </style>
        </head>

        <body>

          <jsp:include page="navbar.jsp" />

          <div class="hero">
            <h2>My Property Listings</h2>
            <p>Manage, update and track your rental properties</p>
          </div>

          <div class="container mb-5">
            <div class="glass p-4">

              <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
                <h4 class="fw-bold mb-0">
                  <i class="bi bi-building text-primary"></i> My Listings
                </h4>

                <a href="<%=request.getContextPath()%>/add-property.jsp" class="btn btn-success">
                  <i class="bi bi-plus-circle"></i> Add Property
                </a>
              </div>

              <div class="row g-4">

                <% if (props==null || props.isEmpty()) { %>

                  <div class="col-12">
                    <div class="alert alert-info text-center shadow-sm">
                      <i class="bi bi-info-circle"></i>
                      You have not added any properties yet.
                    </div>
                  </div>

                  <% } else { for (Map<String,Object> p : props) {

                    String imagePath = (String) p.get("image");
                    if (imagePath == null || imagePath.trim().isEmpty()) {
                    imagePath = "assets/no-image.png";
                    }

                    String src;
                    if (imagePath.startsWith("http")) {
                    src = imagePath;
                    } else if (imagePath.startsWith("assets/")) {
                    src = request.getContextPath() + "/" + imagePath;
                    } else {
                    // ✅ USE ImageServlet
                    src = request.getContextPath() + "/image?name=" + imagePath;
                    }

                    String status = (String) p.get("status");
                    if (status == null) status = "AVAILABLE";

                    Integer propertyId = (Integer) p.get("id");
                    %>

                    <div class="col-md-6 col-lg-4">
                      <div class="card property-card h-100">

                        <div class="img-wrapper">
                          <img src="<%=src%>" class="property-img" alt="Property Image"
                            onerror="this.src='<%=request.getContextPath()%>/assets/no-image.png'">
                        </div>

                        <div class="card-body d-flex flex-column">

                          <div class="d-flex justify-content-between align-items-start mb-1">
                            <h5 class="fw-semibold mb-0">
                              <%= p.get("title") %>
                            </h5>

                            <% if ("AVAILABLE".equalsIgnoreCase(status)) { %>
                              <span class="badge bg-success badge-status">AVAILABLE</span>
                              <% } else { %>
                                <span class="badge bg-secondary badge-status">RENTED</span>
                                <% } %>
                          </div>

                          <p class="text-muted mb-1">
                            <i class="bi bi-geo-alt-fill"></i>
                            <%= p.get("location") %>
                          </p>

                          <p class="price-text mb-3">
                            ₹ <%= p.get("rent") %> / month
                          </p>

                          <div class="mt-auto d-flex flex-column gap-2">

                            <a href="<%=request.getContextPath()%>/details.jsp?id=<%=propertyId%>"
                              class="btn btn-primary btn-sm action-btn">
                              View Details
                            </a>

                            <a href="<%=request.getContextPath()%>/edit-property.jsp?id=<%=propertyId%>"
                              class="btn btn-outline-secondary btn-sm action-btn">
                              Edit
                            </a>

                            <% if ("AVAILABLE".equalsIgnoreCase(status)) { %>
                              <form action="<%=request.getContextPath()%>/markRented" method="post">
                                <input type="hidden" name="propertyId" value="<%=propertyId%>">
                                <button class="btn btn-outline-danger btn-sm action-btn w-100">
                                  Mark as Rented
                                </button>
                              </form>
                              <% } else { %>
                                <form action="<%=request.getContextPath()%>/markAvailable" method="post">
                                  <input type="hidden" name="propertyId" value="<%=propertyId%>">
                                  <button class="btn btn-outline-success btn-sm action-btn w-100">
                                    Mark as Available
                                  </button>
                                </form>
                                <% } %>

                          </div>
                        </div>
                      </div>
                    </div>

                    <% } } %>

              </div>
            </div>
          </div>

          <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>