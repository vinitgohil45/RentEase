<%@ page import="java.sql.*,java.time.*,java.time.format.DateTimeFormatter" %>
<%
String myEmail = (String) session.getAttribute("userEmail");
int propertyId = Integer.parseInt(request.getParameter("propertyId"));
String toEmail = request.getParameter("to");

DateTimeFormatter timeFmt = DateTimeFormatter.ofPattern("h:mm a");

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = utils.DBConfig.getConnection();

// mark received messages as seen
PreparedStatement seenPs = con.prepareStatement(
 "UPDATE messages SET seen=TRUE WHERE receiver_email=? AND sender_email=? AND property_id=?"
);
seenPs.setString(1, myEmail);
seenPs.setString(2, toEmail);
seenPs.setInt(3, propertyId);
seenPs.executeUpdate();

PreparedStatement ps = con.prepareStatement(
 "SELECT * FROM messages WHERE property_id=? AND " +
 "((sender_email=? AND receiver_email=?) OR (sender_email=? AND receiver_email=?)) " +
 "ORDER BY sent_at"
);

ps.setInt(1, propertyId);
ps.setString(2, myEmail);
ps.setString(3, toEmail);
ps.setString(4, toEmail);
ps.setString(5, myEmail);

ResultSet rs = ps.executeQuery();

while (rs.next()) {
    String sender = rs.getString("sender_email");
    String msg = rs.getString("message");
    boolean seen = rs.getBoolean("seen");
    Timestamp ts = rs.getTimestamp("sent_at");

    boolean isMe = sender.equals(myEmail);
    LocalTime t = ts.toLocalDateTime().toLocalTime();
%>

<div class="message <%= isMe ? "me" : "other" %>">
    <div><%= msg %></div>

    <div class="time">
        <%= t.format(timeFmt) %>
        <% if (isMe) { %>
            <span style="margin-left:5px;color:<%= seen ? "#0d6efd" : "#999" %>">
              <%= seen ? "✔✔" : "✔" %>
            </span>
        <% } %>
    </div>
</div>

<%
}
%>
