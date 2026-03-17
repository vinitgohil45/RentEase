<%@ page contentType="text/html; charset=UTF-8" %>
  <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

      <!DOCTYPE html>
      <html lang="en">

      <head>
        <meta charset="UTF-8">
        <title>Available Properties | RentEase</title>
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

        <style>
          /* ===== GLOBAL ===== */
          body {
            background: #f1f5f9;
            font-family: 'Segoe UI', system-ui, sans-serif;
          }

          /* ===== HERO ===== */
          .hero {
            background:
              linear-gradient(rgba(0, 0, 0, .55), rgba(0, 0, 0, .55)),
              url("https://images.unsplash.com/photo-1560185127-6ed189bf02f4") center/cover;
            padding: 100px 20px 80px;
            color: #fff;
            text-align: center;
          }

          .hero h2 {
            font-weight: 800;
            font-size: 2.4rem;
          }

          .hero p {
            color: #e5e7eb;
            font-size: 1.1rem;
          }

          /* ===== SEARCH CARD ===== */
          .search-card {
            background: rgba(255, 255, 255, .96);
            backdrop-filter: blur(14px);
            border-radius: 22px;
            padding: 22px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, .18);
            margin-top: -50px;
          }

          /* ===== PROPERTY CARD ===== */
          .property-card {
            border: none;
            border-radius: 20px;
            overflow: hidden;
            transition: .3s ease;
            box-shadow: 0 14px 35px rgba(0, 0, 0, .14);
          }

          .property-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 35px 70px rgba(0, 0, 0, .22);
          }

          .property-img {
            height: 230px;
            object-fit: cover;
          }

          /* ===== PRICE TAG ===== */
          .price-pill {
            background: #16a34a;
            color: #fff;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
          }

          /* ===== STATUS ===== */
          .status-badge {
            font-size: 12px;
            padding: 6px 16px;
            border-radius: 20px;
          }

          /* ===== BUTTON ===== */
          .btn {
            border-radius: 14px;
          }

          /* ===== WHY SECTION ===== */
          .why-box {
            background: #fff;
            border-radius: 20px;
            padding: 35px 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, .12);
          }
        </style>
      </head>

      <body>

        <jsp:include page="navbar.jsp" />

        <!-- ===== HERO ===== -->
        <div class="hero">
          <h2>Find Your Next Home</h2>
          <p>Browse verified rental properties across your city</p>
        </div>

        <div class="container">

          <!-- ===== SEARCH ===== -->
          <div class="search-card mb-5">
            <form action="${pageContext.request.contextPath}/properties" method="get" class="row g-3 align-items-end">

              <div class="col-md-4">
                <label class="form-label small">Search</label>
                <input type="text" name="q" value="${search}" class="form-control"
                  placeholder="Title, location or type">
              </div>

              <div class="col-md-3">
                <label class="form-label small">Min Rent</label>
                <input type="number" name="minRent" value="${minRent}" class="form-control" placeholder="₹ Min">
              </div>

              <div class="col-md-3">
                <label class="form-label small">Max Rent</label>
                <input type="number" name="maxRent" value="${maxRent}" class="form-control" placeholder="₹ Max">
              </div>

              <div class="col-md-2 d-grid">
                <button class="btn btn-primary">
                  <i class="bi bi-search"></i> Search
                </button>
              </div>
            </form>
          </div>

          <!-- ===== PROPERTIES GRID ===== -->
          <div class="row row-cols-1 row-cols-md-3 g-4 mb-5">

            <c:forEach var="p" items="${properties}">
              <div class="col">
                <div class="card property-card h-100">

                  <c:choose>
                    <c:when test="${not empty p.image and fn:startsWith(p.image, 'uploads/')}">
                      <img src="${pageContext.request.contextPath}/image?name=${p.image}" class="property-img"
                        alt="Property image">
                    </c:when>
                    <c:when test="${not empty p.image and fn:startsWith(p.image, 'http')}">
                      <img src="${p.image}" class="property-img" alt="Property image">
                    </c:when>
                    <c:otherwise>
                      <img src="${pageContext.request.contextPath}/${empty p.image ? 'pexels.jpg' : p.image}"
                        class="property-img" alt="Property image">
                    </c:otherwise>
                  </c:choose>

                  <div class="card-body d-flex flex-column">

                    <div class="d-flex justify-content-between align-items-start mb-1">
                      <h6 class="fw-semibold mb-0">${p.title}</h6>
                      <span class="price-pill">₹${p.rent}</span>
                    </div>

                    <small class="text-muted">${p.type}</small>

                    <small class="text-muted mt-1 mb-3">
                      <i class="bi bi-geo-alt-fill"></i> ${p.location}
                    </small>

                    <span class="status-badge bg-success text-white mb-3 align-self-start">
                      AVAILABLE
                    </span>

                    <a href="details.jsp?id=${p.id}" class="btn btn-outline-primary mt-auto w-100">
                      View Details
                    </a>

                  </div>
                </div>
              </div>
            </c:forEach>

          </div>

          <!-- ===== EMPTY STATE ===== -->
          <c:if test="${empty properties}">
            <div class="alert alert-info text-center mt-5">
              No properties found matching your search.
            </div>
          </c:if>

          <!-- ===== WHY RENTEASE ===== -->
          <div class="why-box mb-5">
            <h4 class="text-center fw-bold mb-4">Why Choose RentEase?</h4>

            <div class="row text-center g-4">

              <div class="col-md-4">
                <i class="bi bi-shield-check fs-1 text-primary"></i>
                <h6 class="fw-semibold mt-2">Verified Listings</h6>
                <p class="text-muted small">
                  Every property is posted by verified landlords.
                </p>
              </div>

              <div class="col-md-4">
                <i class="bi bi-lightning-charge fs-1 text-success"></i>
                <h6 class="fw-semibold mt-2">Instant Requests</h6>
                <p class="text-muted small">
                  Send booking requests directly, no brokers.
                </p>
              </div>

              <div class="col-md-4">
                <i class="bi bi-house-heart fs-1 text-danger"></i>
                <h6 class="fw-semibold mt-2">Trusted Platform</h6>
                <p class="text-muted small">
                  Designed for smooth renting experience.
                </p>
              </div>

            </div>
          </div>

        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
      </body>

      </html>