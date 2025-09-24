<%@page import="com.Entity.*" %>

<%
    Player player = (Player) request.getAttribute("player");
    if (player == null) {
        response.sendRedirect("coach.jsp?error=NoPlayer");
        return;
    }
%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<div class="container mt-5">
  <h3>Player Details</h3>
  <table class="table table-bordered">
    <tr><th>ID</th><td><%=player.getPid() %></td></tr>
    <tr><th>Name</th><td><%= player.getpName() %></td></tr>
    <tr><th>Email</th><td><%= player.getpEmail() %></td></tr>
    <tr><th>Role</th><td><%= player.getpRole() %></td></tr>
  </table>
  <a href="coach.jsp" class="btn btn-success">Back to Players</a>
</div>
</body>
</html>