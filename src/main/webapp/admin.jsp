<%@page import="com.Dao.coachDao"%>
<%@page import="com.Factory.FactoryProvider"%>
<%@page import="com.Dao.playerDao"%>
<%@page import="com.Entity.Player"%>
<%@page import="com.Entity.user"%>
<%@page import="com.Entity.Coach"%>
<%@page import="java.util.*"%>


<%
	user  u=(user)session.getAttribute("current_user");
	if(u==null){
		session.setAttribute("log_error", "PLEASE LOGIN FIRST ! ");
		response.sendRedirect("login.jsp");
		return;
	}else{
		if(u.getuType().equals("normal")){
			session.setAttribute("log_error","YOU ARE NOT ADMIN ! ");
			response.sendRedirect("login.jsp");
			return;
			
		}
	}
%>
	

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Dashboard - Cricket Coaching Management System</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: #f8f9fa;
    }
    .sidebar {
      height: 100vh;
      background: #198754; /* cricket green */
      color: white;
      padding: 20px;
    }
    .sidebar h3 {
      text-align: center;
      margin-bottom: 30px;
      font-weight: bold;
    }
    .sidebar a {
      display: block;
      color: white;
      text-decoration: none;
      padding: 10px;
      border-radius: 5px;
      margin-bottom: 10px;
    }
    .sidebar a:hover {
      background: rgba(255, 255, 255, 0.2);
    }
    .content {
      padding: 30px;
    }
    .card {
      margin-bottom: 20px;
      border-radius: 12px;
      box-shadow: 0px 6px 12px rgba(0, 0, 0, 0.1);
    }
  </style>
</head>
<body>

<%@include file="components/message.jsp" %>
<div class="container-fluid">
  <div class="row">
    
    <!-- Sidebar -->
    <div class="col-md-3 col-lg-2 sidebar">
      <h3>Admin Panel</h3>
      <a href="#dashboard">🏠 Dashboard</a>
      <a href="#addPlayer">👤 Add Player</a>
      <a href="#addCoach">🎓 Add Coach</a>
      <!-- <a href="#fees">💰 Fees Module</a>-->
      <a href="#showPlayer">👤 Show Players and Coach</a>
      <a href="edit.jsp" >⚙️ Manage Records</a>
      
      <a href="logoutAdmin"  onclick="return confirm('Are you sure you want to logout?');">
 🚪 Logout
</a>

    </div>

    <!-- Main Content -->
    <div class="col-md-9 col-lg-10 content">
      
      <!-- Dashboard -->
      <div id="dashboard">
        <h2>Welcome, Admin</h2>
        <p>Here you can manage players, coaches, fees, and academy records.</p>
      </div>

      <!-- Add Player -->
      <div id="addPlayer" class="card p-4">
        <h4>Add Player</h4>
        <form action="player" method="post">
          <div class="mb-3">
            <label class="form-label">Player Name</label>
            <input type="text" name="name" class="form-control" placeholder="Enter player name" required>
          </div>
           <div class="mb-3">
            <label class="form-label">Player Email</label>
            <input type="email" name="email" class="form-control" placeholder="Enter player Email" required>
          </div>
            <div class="mb-3">
            <label class="form-label">Player Password</label>
            <input type="password" name="password" class="form-control" placeholder="Enter player new Password" required>
          </div>
           <div class="mb-3">
            <label class="form-label">Player Phone</label>
            <input type="number" name="phone" class="form-control" placeholder="Enter player PhoneNo" required>
          </div>
           <div class="mb-3">
            <label class="form-label">Player Address</label>
            <textarea rows="" cols="" class="form-control" name="address" required></textarea>
          </div>
           <div class="mb-3">
            <label class="form-label">Player Gender</label>
            <div class="form-check">
			  <input class="form-check-input" type="radio" name="gender" value="male" id="flexRadioDefault1">
			  <label class="form-check-label" for="flexRadioDefault1">
			    Male
			  </label>
			</div>
			<div class="form-check">
			  <input class="form-check-input" type="radio" name="gender" value="female" id="flexRadioDefault2" checked>
			  <label class="form-check-label" for="flexRadioDefault2">
			    Female
			  </label>
			</div>
          </div>
              <div class="mb-3">
            <label class="form-label">Player Age</label>
            <input type="number" name="age" class="form-control" placeholder="Enter player Age" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Role</label>
            <select class="form-control" name="role" required>
              <option value="batsman">Batsman</option>
              <option value="bowler">Bowler</option>
              <option value="all_rounder">All-Rounder</option>
              <option value="wicket_keeper">Wicket-Keeper</option>
            </select>
          </div>
          <%
          	coachDao cdnew=new coachDao(FactoryProvider.getFactory());
			List<Coach> cnew=cdnew.getAllCoach();
          %>
           <div class="mb-3">
            <label class="form-label">Select Your Coach</label>
            <select class="form-control" name="cid" required>
            <%
            	for(Coach list:cnew){
            		%>
            		 <option value="<%= list.getcId()%>"><%=list.getcName() %></option>
            		<%
            	}
            %>
             
            </select>
          </div>
          
          <button class="btn btn-success">Add Player</button>
        </form>
      </div>

      <!-- Add Coach -->
      <div id="addCoach" class="card p-4">
        <h4>Add Coach</h4>
        <form action="coach" method="post" enctype="multipart/form-data">
          <div class="mb-3">
            <label class="form-label">Coach Name</label>
            <input type="text" name="name" class="form-control" placeholder="Enter coach name" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Coach Email</label>
            <input type="email" name="email" class="form-control" placeholder="Enter Coach Email" required>
          </div>
             <div class="mb-3">
            <label class="form-label">Coach Password</label>
            <input type="password" name="password" class="form-control" placeholder="set Coach Password" required>
          </div>
           <div class="mb-3">
            <label class="form-label">Coach Phone</label>
            <input type="number" name="phone" class="form-control" placeholder="Enter Coach PhoneNo" required>
          </div>
           <div class="mb-3">
            <label class="form-label">Coach Address</label>
            <textarea rows="" cols="" class="form-control" name="address" required></textarea>
          </div>
           <div class="mb-3">
            <label class="form-label">Coach Gender</label>
            <div class="form-check">
			  <input class="form-check-input" type="radio" name="gender" value="male" id="flexRadioDefault1"checked>
			  <label class="form-check-label" for="flexRadioDefault1">
			    Male
			  </label>
			</div>
			<div class="form-check">
			  <input class="form-check-input" type="radio" name="gender" value="female" id="flexRadioDefault2" >
			  <label class="form-check-label" for="flexRadioDefault2">
			    Female
			  </label>
			</div>
          </div>
              <div class="mb-3">
            <label class="form-label">Coach Age</label>
            <input type="number" name="age" class="form-control" placeholder="Enter Coach Age" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Specialization</label>
            <select class="form-control" name="specialization" required>
              <option value="Batting">Batting</option>
              <option value="Bowling">Bowling</option>
              <option vlaue="Fielding">Fielding</option>
              <option vlaue="Fitness">Fitness</option>
            </select>
          </div>
          <div class="mb-3">
            <label class="form-label">Experience (Years)</label>
            <input type="number" name="experience" class="form-control" placeholder="Enter experience in years" required>
          </div>
           <div class="mb-3">
            <label class="form-label">Coach Image</label>
            <input type="file" name="image" class="form-control" required>
          </div>
          <button class="btn btn-success">Add Coach</button>
        </form>
      </div>

      <!-- Fees Module 
      <div id="fees" class="card p-4">
        <h4>Fees Module</h4>
        <form>
          <div class="mb-3">
            <label class="form-label">Player Name</label>
            <input type="text" class="form-control" placeholder="Enter player name" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Amount</label>
            <input type="number" class="form-control" placeholder="Enter fee amount" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Date</label>
            <input type="date" class="form-control" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Status</label>
            <select class="form-control" required>
              <option>Paid</option>
              <option>Pending</option>
            </select>
          </div>
          <button class="btn btn-success">Record Fees</button>
        </form>
      </div>
-->
      <!-- Manage Records -->
      <h1>COACHES</h1>
      <div id="manage" class="card p-4">
        <h4>Coach Records</h4>
        <p>Here you can view coaches</p>
        <!-- Placeholder Table -->
        <%
        	coachDao cd=new coachDao(FactoryProvider.getFactory());
			List<Coach> clist=cd.getAllCoach();
					
        %>
        <table class="table table-bordered">
          <thead class="table-success">
            <tr>
              <th>ID</th>
              <th>Name</th>
              <th>Email</th>
              <th>Phone</th>
              <th>Experience</th>
              <th>Specialization</th>
            </tr>
          </thead>
          
          <tbody>
          <%
          for(Coach c:clist){
        	  %>
          <tr>
              <td><%=c.getcId() %></td>
              <td><%=c.getcName() %></td>
              <td><%=c.getcEmail() %></td>
              <td><%=c.getcPhone() %></td>
              <td><%=c.getcExperiences() %></td>
              <td><%=c.getcSpecialization() %></td>
            </tr>
            <%
          }
          %>
            
          </tbody>
        </table>
      </div>
      <!-- plyers show -->
      <h1>PLAYERS</h1>
<div id="showPlayer" class="card p-4">
        <h4>Manage Records</h4>
        <h3>Here you can view  players</h3>
        <!-- Placeholder Table -->
        <%
        	Player p=new Player();
        %>
         <input type="hidden" name="id" value="<%=p.getPid() %>">
        <table class="table table-bordered">
          <thead class="table-success">
            <tr>
              <th>ID</th>
              <th>Name</th>
              <th>Address</th>
              <th>Email</th>
              <th>Phone</th>
              <th>Gender</th>
              <th>Role</th>
              <th>Age</th>
              
            </tr>
          </thead>
          <tbody>
         
          <%
          	
			playerDao pd=new playerDao(FactoryProvider.getFactory());
			List<Player> list=pd.getAllPlayer();
			for(Player plist: list)
			{
			%>
			 	   <tr>
			 	   
               <td><%=plist.getPid() %></td>
               <td><%=plist.getpName() %></td>
               <td><%=plist.getpAddress() %></td>
               <td><%=plist.getpEmail() %></td>
               <td><%=plist.getpPhone() %></td>
               <td><%=plist.getpGender() %></td>
               <td><%=plist.getpRole() %></td>
               <td><%=plist.getpAge() %></td>
              
             </tr>
			<%
			}
          %>
        
          
            </tbody>
            </table>
            </form>
            </div>
            
            

		
	
    </div>
  </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
