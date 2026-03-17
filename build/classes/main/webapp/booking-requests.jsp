<%@ page contentType="text/html; charset=UTF-8" %>
  <%@ page import="java.sql.*" %>
    <%@ page session="true" %>

      <!-- REMOVED ResultSet import/usage. Using List<Map> now. -->

      <!DOCTYPE html>
      <html>

      <head>
        <title>Booking Requests | RentEase</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
      </head>

      <body class="bg-light">

        <jsp:include page="navbar.jsp" />

        <div class="container mt-4">

          <h4 class="mb-3">Booking Requests</h4>

          <table class="table table-bordered shadow-sm">
            <thead class="table-light">
              <tr>
                <th>Property</th>
                <th>Tenant</th>
                <th>Status</th>
                <th>Action</th>
              </tr>
            </thead>

            <tbody>
              <% java.util.List<java.util.Map<String, Object>> requests =
                (java.util.List<java.util.Map<String, Object>>) request.getAttribute("requests");

                  boolean hasData = false;

                  if (requests != null) {
                  for (java.util.Map<String, Object> reqMap : requests) {
                    hasData = true;
                    String status = (String) reqMap.get("status");
                    String title = (String) reqMap.get("title");
                    String tenant = (String) reqMap.get("tenant_email");
                    Integer id = (Integer) reqMap.get("id");
                    %>
                    <tr>
                      <td>
                        <%= title %>
                      </td>
                      <td>
                        <%= tenant %>
                      </td>
                      <td>
                        <span class="badge bg-warning text-dark">
                          <%= status %>
                        </span>
                      </td>
                      <td>
                        <% if ("PENDING".equalsIgnoreCase(status)) { %>

                          <form action="updateBookingStatus" method="post" class="d-inline">
                            <input type="hidden" name="id" value="<%= id %>">
                            <input type="hidden" name="status" value="APPROVED">
                            <button class="btn btn-success btn-sm">Approve</button>
                          </form>

                          <form action="updateBookingStatus" method="post" class="d-inline">
                            <input type="hidden" name="id" value="<%= id %>">
                            <input type="hidden" name="status" value="REJECTED">
                            <button class="btn btn-danger btn-sm">Reject</button>
                          </form>

                          <% } else { %>
                            —
                            <% } %>
                      </td>
                    </tr>
                    <% } } %>

                      <% if (!hasData) { %>
                        <tr>
                          <td colspan="4" class="text-center text-muted">
                            No booking requests yet
                          </td>
                        </tr>
                        <% } %>

            </tbody>
          </table>

        </div>

      </body>

      </html>