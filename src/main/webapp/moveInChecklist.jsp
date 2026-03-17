<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="property.ChecklistItem" %>

<!DOCTYPE html>
<html>
<head>
    <title>Move-in Checklist | RentEase</title>

    <!-- Bootstrap CSS -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet">
</head>
<body>

<div class="container mt-4">

    <h3 class="mb-2">🏠 Move-in Readiness Checklist</h3>
    <p class="text-muted">
        Complete the steps below to finish your move-in process.
    </p>

    <%
        List<ChecklistItem> checklist =
            (List<ChecklistItem>) request.getAttribute("checklist");

        Integer bookingId =
            (Integer) request.getAttribute("bookingId");

        Integer totalItems =
            (Integer) request.getAttribute("totalItems");

        Integer completedItems =
            (Integer) request.getAttribute("completedItems");

        Integer progressPercent =
            (Integer) request.getAttribute("progressPercent");

        // ✅ SAFETY DEFAULTS (IMPORTANT)
        if (totalItems == null) totalItems = 0;
        if (completedItems == null) completedItems = 0;
        if (progressPercent == null) progressPercent = 0;
    %>

    <!-- ================= PROGRESS BAR ================= -->
    <% if (totalItems > 0) { %>
        <div class="mb-4">
            <p>
                <strong>Progress:</strong>
                <%= completedItems %> / <%= totalItems %> completed
            </p>

            <div class="progress">
                <div class="progress-bar bg-success"
                     role="progressbar"
                     style="width: <%= progressPercent %>%"
                     aria-valuenow="<%= progressPercent %>"
                     aria-valuemin="0"
                     aria-valuemax="100">
                    <%= progressPercent %>%
                </div>
            </div>
        </div>
    <% } %>

    <!-- ================= EMPTY CHECKLIST ================= -->
    <% if (checklist == null || checklist.isEmpty()) { %>
        <div class="alert alert-warning">
            No checklist items found.
        </div>
    <% } else { %>

        <!-- ================= CHECKLIST ITEMS ================= -->
        <ul class="list-group mt-3">
            <% for (ChecklistItem item : checklist) { %>

                <li class="list-group-item d-flex justify-content-between align-items-center">

                    <span><%= item.getItemName() %></span>

                    <% if ("COMPLETED".equalsIgnoreCase(item.getStatus())) { %>

                        <span class="badge bg-success">Completed</span>

                    <% } else { %>

                        <form action="<%= request.getContextPath() %>/updateChecklistStatus"
                              method="post"
                              style="margin:0;">

                            <input type="hidden"
                                   name="checklistId"
                                   value="<%= item.getId() %>">

                            <input type="hidden"
                                   name="bookingId"
                                   value="<%= bookingId %>">

                            <button type="submit"
                                    class="btn btn-sm btn-outline-success">
                                Mark Done
                            </button>
                        </form>

                    <% } %>

                </li>

            <% } %>
        </ul>

        <!-- ================= FINAL COMPLETE MOVE-IN ================= -->
        <% if (progressPercent == 100 && bookingId != null) { %>

            <div class="alert alert-success mt-4">
                <h5 class="mb-3">🎉 All steps completed!</h5>

                <form action="<%= request.getContextPath() %>/completeMoveIn"
                      method="post">

                    <input type="hidden"
                           name="bookingId"
                           value="<%= bookingId %>">

                    <button type="submit"
                            class="btn btn-success">
                        Complete Move-in
                    </button>
                </form>
            </div>

        <% } %>

    <% } %>

    <!-- ================= BACK BUTTON ================= -->
    <div class="mt-4">
        <a href="<%= request.getContextPath() %>/myBookingRequests"
           class="btn btn-secondary">
            ← Back to My Bookings
        </a>
    </div>

</div>

</body>
</html>
