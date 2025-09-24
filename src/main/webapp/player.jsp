<%@page import="com.Servlets.performanceTrack"%>
<%@page import="com.Dao.performanceDao"%>
<%@page import="com.Entity.Notification"%>
<%@page import="com.Dao.notificationDao"%>
<%@page import="com.Entity.Traning"%>
<%@page import="java.util.List"%>
<%@page import="com.Factory.FactoryProvider"%>
<%@page import="com.Dao.traningDao"%>
<%@page import="com.Entity.Player"%>
<%@page import="com.Entity.Coach"%>
<%@page import="com.Entity.PerformanceTrack"%>

<%
	Player p=(Player)session.getAttribute("current-player");
	
	if(p==null){
		session.setAttribute("log_error", "PLEASE LOGIN FIRST ! ");
		response.sendRedirect("login.jsp");
		return;
	}
%>




<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Player Dashboard - CCMS</title>
  <style>
    body {
      margin: 0;
      font-family: Arial, sans-serif;
      display: flex;
      height: 100vh;
      background: #f9fdf9;
    }

    /* Sidebar */
    .sidebar {
      width: 220px;
      background: #198754;
      color: #fff;
      padding: 20px;
      display: flex;
      flex-direction: column;
      align-items: center;
    }

    .sidebar img {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      border: 3px solid #fff;
      margin-bottom: 10px;
    }

    .sidebar h2 {
      font-size: 18px;
      margin: 10px 0;
    }

    .menu {
      list-style: none;
      padding: 0;
      margin-top: 20px;
      width: 100%;
    }

    .menu li {
      margin: 10px 0;
    }

    .menu a {
      text-decoration: none;
      color: #fff;
      display: block;
      padding: 10px;
      border-radius: 5px;
      transition: 0.3s;
    }

    .menu a:hover {
      background: #157347;
    }

    /* Main Content */
    .main {
      flex: 1;
      padding: 20px;
      overflow-y: auto;
    }

    .card {
      background: #fff;
      padding: 20px;
      margin-bottom: 20px;
      border-radius: 10px;
      box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
    }

    .card h3 {
      margin-top: 0;
      color: #198754;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 10px;
    }

    table, th, td {
      border: 1px solid #ddd;
    }

    th, td {
      padding: 10px;
      text-align: left;
    }

    th {
      background: #198754;
      color: #fff;
    }

    .btn {
      background: #198754;
      color: #fff;
      padding: 6px 12px;
      border-radius: 5px;
      text-decoration: none;
      font-size: 14px;
    }

    .btn:hover {
      background: #157347;
    }
  </style>
</head>
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  
<body>

  <!-- Sidebar -->
  <div class="sidebar">
    <img src="https://via.placeholder.com/80" alt="Player">
    <h2><%=p.getpName() %></h2>
    <ul class="menu">
      <li><a href="#profile">Profile</a></li>
      <li><a href="#training">Training</a></li>
      <li><a href="#performance">Performance</a></li>
      <li><a href="#announcement">Announcements</a></li>
    </ul>
  </div>

  <!-- Main Content -->
  <div class="main" id="profile">

    <!-- Profile -->
    <div class="card">
      <h3>Profile</h3>
      <p><b>Name:</b> <%=p.getpName() %></p>
      <p><b>Role:</b> <%=p.getpRole() %></p>
      <p><b>Email:</b> <%=p.getpEmail() %></p>
      
      <a href="#" class="btn" data-bs-toggle="modal" data-bs-target="#editProfileModal">Edit Profile</a>

    </div>
<!-- Edit Player Modal -->
<div class="modal fade" id="editProfileModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <form action="playerDeleteUpdate" method="post">
        <div class="modal-header">
          <h5 class="modal-title">Edit Player</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body">
          <input type="hidden" name="type" value="updateFromPlayer">
          <input type="hidden" name="id" value="<%=p.getPid()%>">

          <div class="mb-2">
            <label>Name</label>
            <input type="text" class="form-control" name="name" value="<%=p.getpName()%>" required>
          </div>

          <div class="mb-2">
            <label>Email</label>
            <input type="email" class="form-control" name="email" value="<%=p.getpEmail()%>" required>
          </div>

          <div class="mb-2">
            <label>Password</label>
            <input type="password" class="form-control" name="password" value="<%=p.getpPassword()%>" required>
          </div>

          <div class="mb-2">
            <label>Phone</label>
            <input type="number" class="form-control" name="phone" value="<%=p.getpPhone()%>" required>
          </div>

          <div class="mb-2">
            <label>Address</label>
            <textarea class="form-control" name="address" rows="3"><%=p.getpAddress()%></textarea>
          </div>

          <div class="mb-2">
            <label>Gender</label>
            <select class="form-select" name="gender">
              <option value="male" <%= "male".equals(p.getpGender()) ? "selected" : "" %>>Male</option>
              <option value="female" <%= "female".equals(p.getpGender()) ? "selected" : "" %>>Female</option>
            </select>
          </div>

          <div class="mb-2">
            <label>Age</label>
            <input type="number" class="form-control" name="age" value="<%=p.getpAge()%>" required>
          </div>

          <div class="mb-2">
            <label>Role</label>
            <select class="form-select" name="role">
              <option value="batsman" <%= "batsman".equals(p.getpRole()) ? "selected" : "" %>>Batsman</option>
              <option value="bowler" <%= "bowler".equals(p.getpRole()) ? "selected" : "" %>>Bowler</option>
              <option value="all_rounder" <%= "all_rounder".equals(p.getpRole()) ? "selected" : "" %>>All-Rounder</option>
              <option value="wicket_keeper" <%= "wicket_keeper".equals(p.getpRole()) ? "selected" : "" %>>Wicket-Keeper</option>
            </select>
          </div>
        </div>
        <div class="modal-footer">
          <button type="submit" class="btn btn-success">Update Player</button>
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
        </div>
      </form>
    </div>
  </div>
</div>



    <!-- Training Schedule -->
    <%
    traningDao td=new traningDao(FactoryProvider.getFactory());
	List<Traning> tlist=td.getTraning(p.getCoach().getcId());
    %>
    <div class="card" id="training">
      <h3>Training Schedule</h3>
      <table>
        <tr>
          <th>Date</th>
          <th>Time</th>
          <th>Focus Area</th>
        </tr>
        <%
        	for(Traning t:tlist){
        		%>
        		 <tr>
          <td><%=t.gettDate() %></td>
          <td><%=t.gettTime() %></td>
          <td><%=t.gettFocus() %></td>
        </tr>
        		<%
        	}
        %>
       
        
      </table>
    </div>
	
    <!-- Performance Stats -->
    <%
    	performanceDao pd=new performanceDao(FactoryProvider.getFactory());
    	PerformanceTrack pt=pd.getPerformanceByPlayer(p.getPid());
    	
    %>
   <div class="card" id="performance">
          <h3>Performance Status</h3>
    <% if (pt != null) { %>
        <p><b>Total Runs:</b> <%= pt.getTotalRul() %></p>
        <p><b>Total Wickets:</b> <%= pt.getTotalWicket() %></p>
        <p><b>Fitness Level:</b> <%= pt.getPerformanceStatus() %></p>
    <% } else { %>
        <p>No performance record available.</p>
    <% } %>
    </div>

    <!-- Announcements -->
    
    <%
    	notificationDao nd=new notificationDao(FactoryProvider.getFactory());
    	List<Notification> nlist=nd.getAllNotification(p.getCoach().getcId());
    %>
    <div class="card" id="announcement">
      <h3>Announcements</h3>
      <ul>
      <%
      	for(Notification n:nlist){
      %>
      	<li>📢 <%=n.getnNotification() %></li>
      
      <%
      	}
      %>
        
        
      </ul>
    
    </div>

  </div>

</body>
</html>
