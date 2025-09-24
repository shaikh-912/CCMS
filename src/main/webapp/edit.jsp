<%@page import="com.Entity.*" %>
<%@page import="com.Dao.*" %>
<%@page import="com.Factory.*" %>
<%@page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Manage Players & Coaches - CCMS</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #f4f6f9;
      margin: 0;
      padding: 40px;
    }

    h2 {
      text-align: center;
      margin-bottom: 30px;
      color: #2c3e50;
    }

    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 20px;
    }

    .card {
      background: #fff;
      padding: 25px;
      border-radius: 12px;
      box-shadow: 0px 4px 10px rgba(0,0,0,0.15);
      text-align: center;
      transition: transform 0.2s;
    }

    .card:hover {
      transform: scale(1.03);
    }

    .card h3 {
      margin-bottom: 15px;
      color: #34495e;
    }

    .btn {
      padding: 10px 20px;
      border: none;
      border-radius: 8px;
      background: #3498db;
      color: white;
      font-weight: bold;
      cursor: pointer;
      transition: background 0.3s;
    }

    .btn:hover {
      background: #2980b9;
    }

    /* Modal Styling */
    .modal {
      display: none;
      position: fixed;
      left: 0; top: 0;
      width: 100%; height: 100%;
      background: rgba(0,0,0,0.6);
      justify-content: center;
      align-items: center;
      z-index: 1000;
    }

    .modal-content {
      background: #fff;
      padding: 25px;
      border-radius: 12px;
      width: 400px;
      max-height: 90vh;
      overflow-y: auto;
      box-shadow: 0px 4px 10px rgba(0,0,0,0.25);
      position: relative;
      animation: fadeIn 0.3s;
    }

    @keyframes fadeIn {
      from {opacity: 0; transform: translateY(-20px);}
      to {opacity: 1; transform: translateY(0);}
    }

    .modal h3 {
      margin-bottom: 15px;
      text-align: center;
      color: #2c3e50;
    }

    .modal label {
      display: block;
      margin: 8px 0 5px;
      font-weight: bold;
    }

    .modal input,
    .modal textarea,
    .modal select {
      width: 100%;
      padding: 10px;
      margin-bottom: 15px;
      border: 1px solid #ccc;
      border-radius: 8px;
    }

    .modal-buttons {
      display: flex;
      justify-content: space-between;
    }

    .close {
      position: absolute;
      right: 15px;
      top: 10px;
      font-size: 20px;
      cursor: pointer;
      color: #333;
    }

    .update-btn {
      background: #27ae60;
      color: white;
    }

    .delete-btn {
      background: #e74c3c;
      color: white;
    }
  </style>
</head>
<body>
  <h2>Manage Players & Coaches</h2>

  <div class="grid">
    <div class="card">
      <h3>Update Player</h3>
      <button class="btn" onclick="openModal('updatePlayerModal')">Update</button>
    </div>
    <div class="card">
      <h3>Delete Player</h3>
      <button class="btn" onclick="openModal('deletePlayerModal')">Delete</button>
    </div>
    <div class="card">
      <h3>Update Coach</h3>
      <button class="btn" onclick="openModal('updateCoachModal')">Update</button>
    </div>
    <div class="card">
      <h3>Delete Coach</h3>
      <button class="btn" onclick="openModal('deleteCoachModal')">Delete</button>
    </div>
  </div>

  <!-- Update Player Modal -->
 <!-- Search Form -->
<form action="searchPlayer" method="post">
  <label>Enter Player ID</label>
  <input type="text" name="id" required>
  <button type="submit">Fetch Player</button>
</form>

<!-- Update Player Modal (pre-filled if player found) -->
<%
  Player p = (Player) request.getAttribute("player");
  if (p != null) {
%>
<div class="modal" style="display:block;">
  <div class="modal-content">
    <h3>Update Player</h3>
    <form action="playerDeleteUpdate" method="post">
      <input type="hidden" name="type" value="updatePlayer">
      <input type="hidden" name="id" value="<%=p.getPid()%>">

      <label>Name</label>
      <input type="text" name="name" value="<%=p.getpName()%>" required>

      <label>Email</label>
      <input type="email" name="email" value="<%=p.getpEmail()%>" required>

      <label>Password</label>
      <input type="password" name="password" value="<%=p.getpPassword()%>" required>

      <label>Phone</label>
      <input type="number" name="phone" value="<%=p.getpPhone()%>" required>

      <label>Address</label>
      <textarea name="address" rows="3"><%=p.getpAddress()%></textarea>

      <label>Gender</label>
      <select name="gender">
        <option value="male" <%= "male".equals(p.getpGender()) ? "selected" : "" %>>Male</option>
        <option value="female" <%= "female".equals(p.getpGender()) ? "selected" : "" %>>Female</option>
      </select>

      <label>Age</label>
      <input type="number" name="age" value="<%=p.getpAge()%>" required>

      <label>Role</label>
      <select name="role">
        <option value="batsman" <%= "batsman".equals(p.getpRole()) ? "selected" : "" %>>Batsman</option>
        <option value="bowler" <%= "bowler".equals(p.getpRole()) ? "selected" : "" %>>Bowler</option>
        <option value="all_rounder" <%= "all_rounder".equals(p.getpRole()) ? "selected" : "" %>>All-Rounder</option>
        <option value="wicket_keeper" <%= "wicket_keeper".equals(p.getpRole()) ? "selected" : "" %>>Wicket-Keeper</option>
      </select>
      <label class="form-label">Select Coach</label>
<select class="form-control" name="coachId" required>
  <%
    coachDao cd = new coachDao(FactoryProvider.getFactory());
    List<Coach> coachList = cd.getAllCoach();
    for (Coach c : coachList) {
  %>
    <option value="<%=c.getcId()%>" 
      <%= (p.getCoach() != null && p.getCoach().getcId() == c.getcId()) ? "selected" : "" %>>
      <%=c.getcName()%>
    </option>
  <%
    }
  %>
</select>

      <div class="modal-buttons">
        <button type="submit" class="update-btn">Update</button>
        <a href="edit.jsp" class="delete-btn">Cancel</a>
      </div>
    </form>
  </div>
</div>
<% } %>


  <!-- Delete Player Modal -->
  <div class="modal" id="deletePlayerModal">
    <div class="modal-content">
      <span class="close" onclick="closeModal('deletePlayerModal')">&times;</span>
      <h3>Delete Player</h3>
      <form action="playerDeleteUpdate" method="post">
        <input type="hidden" name="type" value="deletePlayer">
        <label>Player ID</label>
        <input type="text" name="id" required>
        <div class="modal-buttons">
          <button type="submit" class="delete-btn">Delete</button>
          <button type="button" class="update-btn" onclick="closeModal('deletePlayerModal')">Cancel</button>
        </div>
      </form>
    </div>
  </div>

  <!-- Update Coach Modal -->
  <form action="searchCoach" method="post">
  <label>Enter Coach ID</label>
  <input type="text" name="id" required>
  <button type="submit">Fetch Coach</button>
</form>
<%
  Coach c = (Coach) request.getAttribute("coach");
  if (c != null) {
%>
<div class="modal" style="display:block;">
  <div class="modal-content">
    <h3>Update Coach</h3>
    <form action="coachDeleteUpdate" method="post">
      <input type="hidden" name="from" value="adminCoach">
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

      <div class="modal-buttons">
        <button type="submit" class="update-btn">Update</button>
        <a href="editCoach.jsp" class="delete-btn">Cancel</a>
      </div>
    </form>
  </div>
</div>
<%
  }
%>


  <!-- Delete Coach Modal -->
  <div class="modal" id="deleteCoachModal">
    <div class="modal-content">
      <span class="close" onclick="closeModal('deleteCoachModal')">&times;</span>
      <h3>Delete Coach</h3>
      <form action="coachDeleteUpdate" method="post">
        <input type="hidden" name="from" value="coachDelete">
        <label>Coach ID</label>
        <input type="text" name="id" required>
        <div class="modal-buttons">
          <button type="submit" class="delete-btn">Delete</button>
          <button type="button" class="update-btn" onclick="closeModal('deleteCoachModal')">Cancel</button>
        </div>
      </form>
    </div>
  
  </div>
  <h1><a href="admin.jsp" class="btn btn-secondary">⬅ Back to Admin Page</a>
  </h1>
  <script>
    function openModal(id) {
      document.getElementById(id).style.display = "flex";
    }
    function closeModal(id) {
      document.getElementById(id).style.display = "none";
    }
  </script>
</body>
</html>
