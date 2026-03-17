<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ page import="java.sql.*, java.util.*, java.net.URLEncoder" %>
    <%@ page session="true" %>

      <% String currentUser=(String) session.getAttribute("userEmail"); String role=(String)
        session.getAttribute("role"); String idParam=request.getParameter("id"); if(idParam==null){
        out.println("Property not found"); return; } int propertyId=Integer.parseInt(idParam); /* DB CONFIG */ String
        JDBC_URL="jdbc:mysql://localhost:3306/rentaldb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=Asia/Kolkata"
        ; String title="" , location="" , type="" , description="" , landlord="" , listingDate="" ; double rent=0;
        boolean isSaved=false; List<String> images = new ArrayList<>();

          Class.forName("com.mysql.cj.jdbc.Driver");
          Connection con = utils.DBConfig.getConnection();

          /* PROPERTY */
          PreparedStatement ps = con.prepareStatement(
          "SELECT title,rent,location,type,description,landlord_email,listing_date FROM properties WHERE id=?");
          ps.setInt(1,propertyId);
          ResultSet rs = ps.executeQuery();

          if(!rs.next()){
          out.println("Property not found");
          return;
          }

          title=rs.getString("title");
          rent=rs.getDouble("rent");
          location=rs.getString("location");
          type=rs.getString("type");
          description=rs.getString("description");
          landlord=rs.getString("landlord_email");
          listingDate=rs.getString("listing_date");

          /* IMAGES */
          PreparedStatement ip = con.prepareStatement(
          "SELECT image_path FROM property_images WHERE property_id=?");
          ip.setInt(1,propertyId);
          ResultSet ir = ip.executeQuery();
          while(ir.next()){
          images.add(ir.getString("image_path"));
          }
          if(images.isEmpty()){
          images.add("assets/no-image.png");
          }

          /* AMENITIES */
          List<String> amenities = new ArrayList<>();
              PreparedStatement ap = con.prepareStatement(
              "SELECT amenity FROM property_amenities WHERE property_id=?");
              ap.setInt(1, propertyId);
              ResultSet ar = ap.executeQuery();
              while(ar.next()){
              amenities.add(ar.getString("amenity"));
              }

              /* SAVED */
              if(currentUser!=null && "tenant".equalsIgnoreCase(role)){
              PreparedStatement sp = con.prepareStatement(
              "SELECT 1 FROM saved_properties WHERE user_email=? AND property_id=?");
              sp.setString(1,currentUser);
              sp.setInt(2,propertyId);
              isSaved = sp.executeQuery().next();
              sp.close();
              }

              rs.close(); ps.close(); ip.close(); con.close();

              boolean isLoggedIn = currentUser != null;
              boolean isTenant = "tenant".equalsIgnoreCase(role);
              boolean isOwner = isLoggedIn && currentUser.equalsIgnoreCase(landlord);
              String mapQuery = URLEncoder.encode(location + ", India","UTF-8");
              %>

              <!DOCTYPE html>
              <html lang="en">

              <head>
                <title>
                  <%= title %> | RentEase
                </title>
                <meta name="viewport" content="width=device-width, initial-scale=1">

                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
                  rel="stylesheet">

                <style>
                  body {
                    background: #f4f6fa;
                    font-family: system-ui, -apple-system, "Segoe UI";
                  }

                  /* IMAGE SHOWCASE */
                  .image-showcase {
                    background: #fff;
                    border-radius: 18px;
                    padding: 16px;
                    box-shadow: 0 18px 40px rgba(0, 0, 0, .08);
                  }

                  .slider {
                    position: relative;
                    border-radius: 14px;
                    overflow: hidden;
                  }

                  .main-preview {
                    width: 100%;
                    height: 420px;
                    object-fit: cover;
                    display: none;
                    background: #e5e7eb;
                  }

                  .main-preview.active {
                    display: block
                  }

                  .slider-btn {
                    position: absolute;
                    top: 50%;
                    transform: translateY(-50%);
                    background: rgba(0, 0, 0, .6);
                    border: none;
                    color: #fff;
                    width: 42px;
                    height: 42px;
                    border-radius: 50%;
                    font-size: 20px;
                  }

                  .prev {
                    left: 12px
                  }

                  .next {
                    right: 12px
                  }

                  .counter {
                    position: absolute;
                    bottom: 12px;
                    right: 14px;
                    background: rgba(0, 0, 0, .6);
                    color: #fff;
                    padding: 4px 10px;
                    border-radius: 20px;
                    font-size: 12px;
                  }

                  /* THUMBS */
                  .thumb-row {
                    display: flex;
                    gap: 12px;
                    margin-top: 14px;
                    overflow-x: auto;
                  }

                  .thumb-row img {
                    height: 72px;
                    width: 110px;
                    object-fit: cover;
                    border-radius: 10px;
                    opacity: .6;
                    cursor: pointer;
                    border: 2px solid transparent;
                  }

                  .thumb-row img.active {
                    opacity: 1;
                    border-color: #2563eb;
                  }

                  /* INFO */
                  .card-box {
                    background: #fff;
                    border-radius: 16px;
                    box-shadow: 0 18px 40px rgba(0, 0, 0, .08);
                    padding: 22px;
                  }

                  .owner-badge {
                    width: 52px;
                    height: 52px;
                    border-radius: 50%;
                    background: #2563eb;
                    color: #fff;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-weight: 700;
                    font-size: 20px;
                  }

                  .price {
                    font-size: 2rem;
                    font-weight: 800;
                    color: #16a34a;
                  }

                  .sticky {
                    position: sticky;
                    top: 90px
                  }

                  .btn {
                    border-radius: 10px;
                    font-weight: 600
                  }
                </style>
              </head>

              <body>

                <jsp:include page="navbar.jsp" />

                <div class="container my-4">
                  <div class="row g-4">

                    <!-- LEFT -->
                    <div class="col-lg-8">

                      <!-- IMAGE SLIDER -->
                      <div class="image-showcase mb-4">
                        <div class="slider">
                          <% for(int i=0; i < images.size(); i++){ String img=images.get(i); String src; if
                            (img.startsWith("http")) { src=img; } else if (img.startsWith("assets/")) {
                            src=request.getContextPath() + "/" + img; } else { src=request.getContextPath()
                            + "/image?name=" + img; } %>
                            <img src="<%= src %>" class="main-preview <%= i==0 ? " active" : "" %>"
                            onerror="this.src='<%=request.getContextPath()%>/assets/no-image.png'">
                              <% } %>

                                <button class="slider-btn prev" onclick="slide(-1)">‹</button>
                                <button class="slider-btn next" onclick="slide(1)">›</button>
                                <div class="counter" id="counter">1 / <%= images.size() %>
                                </div>
                        </div>

                        <div class="thumb-row">
                          <% for(int i=0; i < images.size(); i++){ String img=images.get(i); String src; if
                            (img.startsWith("http")) { src=img; } else if (img.startsWith("assets/")) {
                            src=request.getContextPath() + "/" + img; } else { src=request.getContextPath()
                            + "/image?name=" + img; } %>
                            <img src="<%= src %>" class="<%= i==0 ? " active" : "" %>"
                            onclick="goTo(<%= i %>)"
                              onerror="this.src='<%=request.getContextPath()%>/assets/no-image.png'">
                                <% } %>
                        </div>
                      </div>


                      <!-- TITLE -->
                      <div class="card-box mb-4">
                        <h4 class="fw-bold">
                          <%= title %>
                        </h4>
                        <div class="text-muted">
                          <i class="bi bi-geo-alt"></i>
                          <%= location %> • <%= type %>
                        </div>
                      </div>

                      <!-- OWNER -->
                      <div class="card-box mb-4 d-flex align-items-center gap-3">
                        <div class="owner-badge">
                          <%= landlord.substring(0,1).toUpperCase() %>
                        </div>
                        <div>
                          <div class="fw-semibold">Property Owner</div>
                          <div class="text-muted small">
                            <%= landlord %>
                          </div>
                        </div>
                      </div>

                      <!-- DESCRIPTION -->
                      <div class="card-box mb-4">
                        <h6 class="fw-semibold">Description</h6>
                        <p class="text-muted mb-0">
                          <%= description %>
                        </p>
                      </div>

                      <!-- AMENITIES -->
                      <% if(!amenities.isEmpty()) { %>
                        <div class="card-box mb-4">
                          <h6 class="fw-semibold mb-3">Amenities</h6>
                          <div class="d-flex flex-wrap gap-2">
                            <% for(String am : amenities) { %>
                              <span class="badge bg-light text-dark border">
                                <i class="bi bi-check-circle-fill text-success"></i>
                                <%= am %>
                              </span>
                              <% } %>
                          </div>
                        </div>
                        <% } %>

                          <!-- MAP -->
                          <div class="card-box">
                            <h6 class="fw-semibold mb-3">Location</h6>
                            <div class="ratio ratio-16x9 rounded overflow-hidden">
                              <iframe src="https://www.google.com/maps?q=<%=mapQuery%>&output=embed"></iframe>
                            </div>
                          </div>

                    </div>

                    <!-- RIGHT -->
                    <div class="col-lg-4">
                      <div class="card-box sticky">

                        <div class="price mb-1">₹ <%= rent %> / month</div>
                        <p class="text-muted"><i class="bi bi-calendar"></i> Listed on <%= listingDate %>
                        </p>

                        <% if(!isLoggedIn){ %>
                          <a href="login.jsp" class="btn btn-primary w-100">Login to Contact</a>

                          <% } else if(isOwner){ %>
                            <div class="alert alert-secondary text-center">
                              This is your property
                            </div>

                            <% } else if(isTenant){ %>

                              <form action="<%=request.getContextPath()%>/saveProperty" method="post">
                                <input type="hidden" name="propertyId" value="<%=propertyId%>">
                                <button class="btn btn-outline-danger w-100 mb-2">
                                  <i class="bi bi-heart"></i>
                                  <%= isSaved?"Saved":"Save Property" %>
                                </button>
                              </form>

                              <form action="<%=request.getContextPath()%>/requestBooking" method="post">
                                <input type="hidden" name="propertyId" value="<%=propertyId%>">
                                <button class="btn btn-warning w-100 mb-2">
                                  <i class="bi bi-calendar-check"></i> Request Booking
                                </button>
                              </form>

                              <a href="chat.jsp?propertyId=<%=propertyId%>&to=<%=landlord%>"
                                class="btn btn-primary w-100">
                                <i class="bi bi-chat-dots"></i> Chat Owner
                              </a>

                              <% } %>

                      </div>
                    </div>

                  </div>
                </div>

                <script>
                  let index = 0;
                  const imgs = document.querySelectorAll(".main-preview");
                  const thumbs = document.querySelectorAll(".thumb-row img");
                  const counter = document.getElementById("counter");

                  function show(i) {
                    imgs.forEach(img => img.classList.remove("active"));
                    thumbs.forEach(t => t.classList.remove("active"));
                    imgs[i].classList.add("active");
                    thumbs[i].classList.add("active");
                    counter.innerText = (i + 1) + " / " + imgs.length;
                    index = i;
                  }
                  function slide(dir) {
                    let next = index + dir;
                    if (next < 0) next = imgs.length - 1;
                    if (next >= imgs.length) next = 0;
                    show(next);
                  }
                  function goTo(i) { show(i); }
                </script>

              </body>

              </html>