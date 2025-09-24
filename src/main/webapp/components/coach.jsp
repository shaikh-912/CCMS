<%@page import="com.Factory.FactoryProvider"%>
<%@page import="com.Dao.coachDao"%>
<%@page import="com.Entity.*"%>
<%@page import="java.util.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Coaches - Cricket Coaching Management System</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    .coaches {
      padding: 60px 0;
      background: #fff;
    }
    .coaches h2 {
      text-align: center;
      margin-bottom: 40px;
      font-weight: bold;
      color: #198754; /* cricket green */
    }
    .coach-card img {
      border-radius: 50%;
      width: 150px;
      height: 150px;
      object-fit: cover;
      margin: 0 auto 15px;
    }
    .card {
      border: none;
      text-align: center;
      padding: 20px;
      transition: transform 0.3s, box-shadow 0.3s;
      cursor: pointer;
    }
    .card:hover {
      transform: translateY(-10px);
      box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.15);
    }
  </style>
</head>
<body>

  <!-- Coaches Section -->
  <section class="coaches">
    <div class="container">
      <h2>Our Coaches</h2>
      <div class="row g-4">
        <%
          coachDao cd = new coachDao(FactoryProvider.getFactory());
          List<Coach> clist = cd.getAllCoach();
          for(Coach c : clist){
        %>
          <!-- Coach Card -->
          <div class="col-md-4">
            <div class="card coach-card" data-bs-toggle="modal" data-bs-target="#coachModal<%=c.getcId()%>">
              <img src="images/<%=c.getcImage() %>" alt="<%=c.getcName()%>">
              <h5 class="card-title"><%= c.getcName()%></h5>
              <p class="card-text"><%=c.getcSpecialization() %></p>
            </div>
          </div>

          <!-- Modal for this coach -->
          <div class="modal fade" id="coachModal<%=c.getcId()%>" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
              <div class="modal-content">
                <div class="modal-header bg-success text-white">
                  <h5 class="modal-title"><%= c.getcName() %> - Details</h5>
                  <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body text-center">
                  <img src="images/<%=c.getcImage()%>" alt="<%=c.getcName()%>" class="img-fluid rounded-circle mb-3" style="width:120px;height:120px;object-fit:cover;">
                  <h6>Specialization: <%= c.getcSpecialization() %></h6>
                  <p><strong>Email:</strong> <%= c.getcEmail() %></p>
                  <p><strong>Experience:</strong> <%= c.getcExperiences() %> years</p>
                </div>
                <div class="modal-footer">
                  <button type="button" class="btn btn-success" data-bs-dismiss="modal">Close</button>
                </div>
              </div>
            </div>
          </div>
        <% } %>
      </div>
    </div>
  </section>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
