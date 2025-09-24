<%@page import="com.Entity.Notification"%>
<%@page import="com.Dao.notificationDao"%>
<%@page import="com.Entity.Traning"%>
<%@page import="com.Dao.traningDao"%>
<%@page import="com.Factory.FactoryProvider"%>
<%@page import="com.Dao.playerDao"%>
<%@page import="com.Entity.Coach"%>
<%@page import="com.Entity.Player"%>
<%@page import="java.util.*" %>

<%
	Coach c=(Coach)session.getAttribute("current-coach");
	if(c==null){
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
  <title>Coach Dashboard - CCMS</title>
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
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  
</head>
<body>

  <!-- Sidebar -->
  <div class="sidebar">
    <img src="images/<%=c.getcImage() %>" alt="Coach">
    <h2><%=c.getcName() %></h2>
    <ul class="menu">
      <li><a href="#profile">Profile</a></li>
      <li><a href="#students">Students</a></li>
      <li><a href="#schedule">Schedule</a></li>
      <li><a href="#performance">Performance</a></li>
      <li><a href="#notification">Notifications</a></li>
    </ul>
  </div>

  <!-- Main Content -->
  <div class="main" >
<%@include file="components/message.jsp" %>	
    <!-- Profile -->
    <div class="card" id="profile">
  <h3>Profile</h3>
  <p><b>Name:</b> <%=c.getcName() %></p>
  <p><b>Specialization:</b> <%=c.getcSpecialization() %></p>
  <p><b>Email:</b> <%=c.getcEmail() %></p>
  
  <!-- Button to trigger modal -->
  <button class="btn" data-bs-toggle="modal" data-bs-target="#editProfileModal">
    Edit Profile
  </button>
</div>
<!-- Edit Profile Modal -->
<div class="modal fade" id="editProfileModal" tabindex="-1" aria-labelledby="editProfileLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title" id="editProfileLabel">Edit Profile</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <div class="modal-body">
        <form action="coachDeleteUpdate" method="post">
        	<input type="hidden" name="from"  value="coachUpdatefromCoach">
          <input type="hidden" name="id" value="<%=c.getcId()%>">

          <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text" class="form-control" name="name" value="<%=c.getcName()%>" required>
          </div>

         

          <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" class="form-control" name="email" value="<%=c.getcEmail()%>" required>
          </div>
          
           <div class="mb-3">
            <label class="form-label">Coach Password</label>
            <input type="password" name="password" value="<%=c.getcPassword() %>" class="form-control" placeholder="set Coach Password" required>
          </div>
           <div class="mb-3">
            <label class="form-label">Coach Phone</label>
            <input type="number" name="phone" value="<%=c.getcPhone() %>" class="form-control" placeholder="Enter Coach PhoneNo" required>
          </div>
           <div class="mb-3">
            <label class="form-label">Coach Address</label>
            <textarea rows="" cols="" class="form-control" name="address" required><%=c.getcAddress() %></textarea>
          </div>
           <div class="mb-3">
            <label class="form-label">Coach Gender</label>
            <select name="gender">
        <option value="male" <%= "male".equals(c.getcGender()) ? "selected" : "" %>>Male</option>
        <option value="female" <%= "female".equals(c.getcGender()) ? "selected" : "" %>>Female</option>
      </select>
          </div>
              <div class="mb-3">
            <label class="form-label">Coach Age</label>
            <input type="number" name="age" value="<%=c.getcAge() %>" class="form-control" placeholder="Enter Coach Age" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Specialization</label>
            	<select name="specialization" required>
			        <option value="batting" <%= "batting".equals(c.getcSpecialization()) ? "selected" : "" %>>Batting</option>
			        <option value="bowling" <%= "bowling".equals(c.getcSpecialization()) ? "selected" : "" %>>Bowling</option>
			        <option value="fielding" <%= "fielding".equals(c.getcSpecialization()) ? "selected" : "" %>>Fielding</option>
			        <option value="fitness" <%= "fitness".equals(c.getcSpecialization()) ? "selected" : "" %>>Fitness</option>
			        <option value="wicket_keeping" <%= "wicket_keeping".equals(c.getcSpecialization()) ? "selected" : "" %>>Wicket Keeping</option>
     		 </select>
          </div>
          <div class="mb-3">
            <label class="form-label">Experience (Years)</label>
            <input type="number" name="experience" class="form-control" value="<%=c.getcExperiences() %>" placeholder="Enter experience in years" required>
          </div>

		
          <button type="submit" class="btn btn-success">Save Changes</button>
        </form>
      </div>

    </div>
  </div>
</div>


<%
	playerDao pd=new playerDao(FactoryProvider.getFactory());
	List<Player> players=pd.getPlayerNameandRole(c.getcId());
%>
    <!-- Manage Students -->
    <div class="card" id="students">
      <h3>Manage Students</h3>
      <table>
        <tr>
          <th>Name</th>
          <th>Role</th>
          <th>Action</th>
        </tr>
  	<%
        	for(Player p:players){
        		
        %>
        <tr>
          <td><%=p.getpName() %></td>
          <td><%=p.getpRole() %></td>
          <td><a href="viewPlayer?pId=<%=p.getPid() %>" class="btn">View</a> <a href="removePlayer?pId=<%=p.getPid() %>"  onclick="return confirm('Are you sure you want to remove this player?');" class="btn">Remove</a></td>
        </tr>
        <%
        	
  	}
        %>
        
        
      </table>
      <br>
      <!-- Button to trigger Add Student Modal -->
<a href="#" class="btn" data-bs-toggle="modal" data-bs-target="#addPlayerModal">Add New Student</a>

    </div>
    
    <!-- Add Player Modal -->
<div class="modal fade" id="addPlayerModal" tabindex="-1" aria-labelledby="addPlayerLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title" id="addPlayerLabel">Add New Player</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <div class="modal-body">
        <form action="addPlayerInSpecificCoach" method="post">
          <!-- Player Name -->
          <div class="mb-3">
            <label class="form-label">Player Name</label>
            <input type="text" name="name" class="form-control" placeholder="Enter player name" required>
          </div>

          <!-- Email -->
          <div class="mb-3">
            <label class="form-label">Player Email</label>
            <input type="email" name="email" class="form-control" placeholder="Enter player Email" required>
          </div>

          <!-- Password -->
          <div class="mb-3">
            <label class="form-label">Player Password</label>
            <input type="password" name="password" class="form-control" placeholder="Enter player password" required>
          </div>

          <!-- Phone -->
          <div class="mb-3">
            <label class="form-label">Player Phone</label>
            <input type="number" name="phone" class="form-control" placeholder="Enter player PhoneNo" required>
          </div>

          <!-- Address -->
          <div class="mb-3">
            <label class="form-label">Player Address</label>
            <textarea class="form-control" name="address" placeholder="Enter address" required></textarea>
          </div>

          <!-- Gender -->
          <div class="mb-3">
            <label class="form-label">Player Gender</label>
            <div class="form-check">
              <input class="form-check-input" type="radio" name="gender" value="male" id="playerMale">
              <label class="form-check-label" for="playerMale">Male</label>
            </div>
            <div class="form-check">
              <input class="form-check-input" type="radio" name="gender" value="female" id="playerFemale" checked>
              <label class="form-check-label" for="playerFemale">Female</label>
            </div>
          </div>

          <!-- Age -->
          <div class="mb-3">
            <label class="form-label">Player Age</label>
            <input type="number" name="age" class="form-control" placeholder="Enter player Age" required>
          </div>

          <!-- Role -->
          <div class="mb-3">
            <label class="form-label">Role</label>
            <select class="form-control" name="role" required>
              <option value="batsman">Batsman</option>
              <option value="bowler">Bowler</option>
              <option value="all_rounder">All-Rounder</option>
              <option value="wicket_keeper">Wicket-Keeper</option>
            </select>
          </div>

          <!-- Hidden coachId from session -->
          <input type="hidden" name="coachId" value="<%=c.getcId()%>">

          <button type="submit" class="btn btn-success w-100">Add Player</button>
        </form>
      </div>

    </div>
  </div>
</div>
    

    <!-- Training Schedule -->
    <%
    	traningDao td=new traningDao(FactoryProvider.getFactory());
    	List<Traning> ltr=td.getTraning(c.getcId());
    	for(Traning t:ltr){
    		%>
    		<div class="card" id="schedule">
      <h3>Training Schedule</h3>
      <p><b>Next Session:</b> <%=t.gettDate() %>, <%=t.gettTime() %></p>
      <p><b>Focus:</b> <%=t.gettFocus() %></p>
    		<%
    	}
    %>
    
    
      <button type="button" class="btn" data-bs-toggle="modal" data-bs-target="#scheduleModal">
    Update Schedule
  </button>
    </div>
<!-- Update Schedule Modal -->
<div class="modal fade" id="scheduleModal" tabindex="-1" aria-labelledby="scheduleModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      
      <div class="modal-header">
        <h5 class="modal-title" id="scheduleModalLabel">Update Training Schedule</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      
      <div class="modal-body">
        <form action="updateTraning" method="post">
          <div class="mb-3">
            <label for="sessionDate" class="form-label">Session Date</label>
            <input type="date" name="date" class="form-control" id="sessionDate" name="sessionDate" required>
          </div>
          <div class="mb-3">
            <label for="sessionTime" class="form-label">Session Time</label>
            <input type="time" name="time" class="form-control" id="sessionTime" name="sessionTime" required>
          </div>
          <div class="mb-3">
            <label for="focus" class="form-label">Focus</label>
            <input type="text" name="focus" class="form-control" id="focus" name="focus" placeholder="Bowling, Batting, Fitness..." required>
            
          </div>
          <button type="submit" class="btn btn-success">Save</button>
        </form>
      </div>
      
    </div>
  </div>
</div>

    <!-- Performance -->
    <%
    	 pd=new playerDao(FactoryProvider.getFactory());
         List<Player> plist=pd.getPlayerByCoachId(c.getcId());
    %>
   <h3>Enter Player Performance</h3>
<form action="performanceTrack" method="post" id="performance">
    <label>Select Player:</label>
    
    <select name="id" required>
       <%
       	for(Player p:plist){
       	%>
       		<option value="<%= p.getPid()%>"><%=p.getpName() %></option>
       	
       	<%
       	}
       %>
            
   
    </select>
    <br><br>
    
    <label>Runs:</label>
    <input type="number" name="runs" required><br><br>
    
    <label>Wickets:</label>
    <input type="number" name="wickets" required><br><br>
    
    <label>Fitness Status:</label>
    <select name="status" required>
        <option value="Fit">Fit</option>
        <option value="Injured">Injured</option>
        <option value="Recovering">Recovering</option>
    </select><br><br>
    
    <button type="submit">Save Performance</button>
</form>


    <!-- Notifications -->
    <!-- Notifications -->
    <%
    	notificationDao nd=new notificationDao(FactoryProvider.getFactory());
    	List<Notification> nlist=nd.getAllNotification(c.getcId());
    %>
<div class="card" id="notification">
  <h3>Notifications</h3>
  <%
    for(Notification n : nlist){
  %>
    <p>📢 <%=n.getnNotification()%> 
      <a href="deleteNotification?id=<%=n.getnId() %>" 
         onclick="return confirm('Delete this notification?');">
         ❌ Delete
      </a>
    </p>
  <%
    }
  %>
</div>

  
  <!-- Trigger Modal -->
  <button type="button" class="btn" data-bs-toggle="modal" data-bs-target="#notificationModal">
    Send Notification
  </button>
</div>

<!-- Notification Modal -->
<div class="modal fade" id="notificationModal" tabindex="-1" aria-labelledby="notificationModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title" id="notificationModalLabel">Send Notification</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <div class="modal-body">
        <form action="sendNotification" method="post">
          <div class="mb-3">
            <label for="message" class="form-label">Message</label>
            <textarea name="message" class="form-control" id="message" rows="4" placeholder="Write your message..." required></textarea>
          </div>
          <button type="submit" class="btn btn-success">Send</button>
        </form>
      </div>

    </div>
  </div>
</div>


  </div>

</body>
</html>
