<%@ page import="java.sql.*,java.time.*,java.time.format.DateTimeFormatter" %>
<%@ page session="true" %>

<%
String myEmail = (String) session.getAttribute("userEmail");
String role = (String) session.getAttribute("role");

if (myEmail == null) {
    response.sendRedirect("login.jsp");
    return;
}

int propertyId = Integer.parseInt(request.getParameter("propertyId"));
String toEmail = request.getParameter("to");

DateTimeFormatter timeFmt = DateTimeFormatter.ofPattern("h:mm a");
%>

<!DOCTYPE html>
<html>
<head>
<title>Chat | RentEase</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
.chat-container {
  max-width: 700px;
  margin: auto;
}

.chat-box {
  height: 450px;
  overflow-y: auto;
  padding: 15px;
  background: #efeae2;
  border-radius: 10px;
  display: flex;
  flex-direction: column;
}

/* Common message */
.message {
  max-width: 70%;
  padding: 10px 14px;
  border-radius: 12px;
  margin-bottom: 10px;
  font-size: 14px;
}

/* Right (You) */
.me {
  background: #d9fdd3;
  align-self: flex-end;
  border-top-right-radius: 0;
}

/* Left (Other) */
.other {
  background: #ffffff;
  align-self: flex-start;
  border-top-left-radius: 0;
}

/* Name */
.message strong {
  font-size: 11px;
  color: #555;
  display: block;
}

/* Time */
.time {
  font-size: 10px;
  color: #777;
  text-align: right;
  margin-top: 4px;
}
</style>

<script>
function loadMessages() {
  fetch("loadMessages.jsp?propertyId=<%=propertyId%>&to=<%=toEmail%>")
    .then(res => res.text())
    .then(data => {
      const chatBox = document.getElementById("chatBox");
      const shouldScroll =
        chatBox.scrollTop + chatBox.clientHeight >= chatBox.scrollHeight - 20;

      chatBox.innerHTML = data;

      if (shouldScroll) {
        chatBox.scrollTop = chatBox.scrollHeight;
      }
    });
}

// auto refresh every 3 seconds
setInterval(loadMessages, 3000);
window.onload = loadMessages;
</script>

</head>

<body class="bg-light">
<jsp:include page="navbar.jsp"/>

<div class="container mt-4 chat-container">

<h5 class="mb-3">
  Chat with <%= toEmail %>
</h5>

<div class="chat-box mb-3" id="chatBox">
  <!-- Messages will load here via AJAX -->
</div>

<!-- SEND MESSAGE -->
<form action="SendMessageServlet" method="post">
  <input type="hidden" name="propertyId" value="<%= propertyId %>">
  <input type="hidden" name="to" value="<%= toEmail %>">

  <div class="input-group">
    <input name="message" class="form-control" placeholder="Type a message..." required>
    <button class="btn btn-success">Send</button>
  </div>
</form>

</div>

</body>
</html>
