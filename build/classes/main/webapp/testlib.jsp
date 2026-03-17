<%@ page import="java.io.File" %>
<%
  String libPath = application.getRealPath("/WEB-INF/lib");
  out.println("<h3>WEB-INF/lib path: " + libPath + "</h3>");
  File lib = new File(libPath);
  if (!lib.exists()) {
    out.println("<p><b>WEB-INF/lib does not exist!</b></p>");
  } else {
    String[] files = lib.list();
    if (files == null) {
      out.println("<p><b>Unable to list files (permission?)</b></p>");
    } else {
      out.println("<ul>");
      for (String f : files) {
        out.println("<li>" + f + "</li>");
      }
      out.println("</ul>");
    }
  }
%>
