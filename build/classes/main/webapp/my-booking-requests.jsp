<%@ page contentType="text/html; charset=UTF-8" %>
  <%@ page import="java.sql.*" %>
    <%@ page session="true" %>

      <% // List<Map> is retrieved below %>

        <!DOCTYPE html>
        <html>

        <head>
          <title>My Booking Requests | RentEase</title>

          <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        </head>

        <body class="bg-light">

          <jsp:include page="navbar.jsp" />

          <div class="container mt-4">

            <h4 class="mb-3">My Booking Requests</h4>

            <table class="table table-bordered shadow-sm">
              <thead class="table-light">
                <tr>
                  <th>Property</th>
                  <th>Location</th>
                  <th>Rent</th>
                  <th>Status</th>
                  <th>Action</th>
                </tr>
              </thead>

              <tbody>
                <% java.util.List<java.util.Map<String, Object>> requests =
                  (java.util.List<java.util.Map<String, Object>>) request.getAttribute("requests");

                    boolean hasData = false;
                    if (requests != null && !requests.isEmpty()) {
                    hasData = true;
                    for (java.util.Map<String, Object> reqMap : requests) {
                      String status = (String) reqMap.get("status");
                      Integer propertyId = (Integer) reqMap.get("property_id");
                      Integer bookingId = (Integer) reqMap.get("booking_id");
                      Double rentAmount = (Double) reqMap.get("rent");
                      String title = (String) reqMap.get("title");
                      String location = (String) reqMap.get("location");
                      %>
                      <tr>
                        <td>
                          <%= title %>
                        </td>
                        <td>
                          <%= location %>
                        </td>
                        <td>₹<%= rentAmount %>
                        </td>
                        <td>
                          <% if (status==null || "PENDING" .equalsIgnoreCase(status)) { %>
                            <span class="badge bg-warning text-dark">Pending</span>
                            <% } else if ("APPROVED".equalsIgnoreCase(status)) { %>
                              <span class="badge bg-success">Approved</span>
                              <% } else if ("PAID".equalsIgnoreCase(status) || "RENTED" .equalsIgnoreCase(status)
                                || "MOVE_IN_COMPLETED" .equalsIgnoreCase(status)) { %>
                                <span class="badge bg-primary">Rented</span>
                                <% } else { %>
                                  <span class="badge bg-danger">Rejected</span>
                                  <% } %>
                        </td>
                        <td>
                          <% if ("APPROVED".equalsIgnoreCase(status)) { %>
                            <a href="pay-rent?propertyId=<%= propertyId %>&amount=<%= rentAmount %>"
                              class="btn btn-sm btn-primary">
                              Pay Rent
                            </a>
                            <% } else if ("PAID".equalsIgnoreCase(status) || "MOVE_IN_COMPLETED"
                              .equalsIgnoreCase(status) || "RENTED" .equalsIgnoreCase(status)) { %>
                              <div class="d-flex gap-1">
                                <a href="pay-rent?propertyId=<%= propertyId %>&amount=<%= rentAmount %>"
                                  class="btn btn-sm btn-outline-primary">
                                  Pay Rent
                                </a>

                                <a href="moveInChecklist?bookingId=<%= bookingId %>"
                                  class="btn btn-sm btn-info text-white">
                                  Checklist
                                </a>
                              </div>
                              <% } else { %>
                                <span class="text-muted">-</span>
                                <% } %>
                        </td>
                      </tr>
                      <% } } %>

                        <% if (!hasData) { %>
                          <tr>
                            <td colspan="5" class="text-center text-muted">
                              No booking requests yet
                            </td>
                          </tr>
                          <% } %>

              </tbody>
            </table>

          </div>

        </body>

        </html>