<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Services - Cricket Coaching Management System</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    .services {
      padding: 60px 0;
      background: #f8f9fa;
    }
    .services h2 {
      text-align: center;
      margin-bottom: 40px;
      font-weight: bold;
    }
    .card {
      border: none;
      transition: transform 0.3s, box-shadow 0.3s;
      cursor: pointer;
    }
    .card:hover {
      transform: translateY(-10px);
      box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.15);
    }
    .card i {
      font-size: 40px;
      color: #198754; /* cricket green */
      margin-bottom: 15px;
    }
  </style>
</head>
<body>

  <!-- Services Section -->
  <section class="services">
    <div class="container">
      <h2>Our Services</h2>
      <div class="row g-4">
        
        <!-- Service 1 -->
        <div class="col-md-4">
          <div class="card text-center p-4" data-bs-toggle="modal" data-bs-target="#service1Modal">
            <i class="bi bi-people-fill"></i>
            <h5 class="card-title">Professional Coaching</h5>
            <p class="card-text">Learn from certified coaches specializing in batting, bowling, and fielding techniques.</p>
          </div>
        </div>

        <!-- Service 2 -->
        <div class="col-md-4">
          <div class="card text-center p-4" data-bs-toggle="modal" data-bs-target="#service2Modal">
            <i class="bi bi-activity"></i>
            <h5 class="card-title">Fitness Training</h5>
            <p class="card-text">Improve stamina, agility, and strength with personalized fitness programs.</p>
          </div>
        </div>

        <!-- Service 3 -->
        <div class="col-md-4">
          <div class="card text-center p-4" data-bs-toggle="modal" data-bs-target="#service3Modal">
            <i class="bi bi-trophy-fill"></i>
            <h5 class="card-title">Match Practice</h5>
            <p class="card-text">Participate in practice matches and tournaments to sharpen your skills in real scenarios.</p>
          </div>
        </div>

      </div>
    </div>
  </section>

  <!-- Modal 1 -->
  <div class="modal fade" id="service1Modal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <div class="modal-header bg-success text-white">
          <h5 class="modal-title">Professional Coaching</h5>
          <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body">
          <p>Our certified coaches provide specialized training in batting, bowling, and fielding. 
          Sessions are tailored to individual player needs with advanced techniques and video analysis.</p>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-success" data-bs-dismiss="modal">Close</button>
        </div>
      </div>
    </div>
  </div>

  <!-- Modal 2 -->
  <div class="modal fade" id="service2Modal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <div class="modal-header bg-success text-white">
          <h5 class="modal-title">Fitness Training</h5>
          <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body">
          <p>Boost your stamina, agility, and endurance with professional fitness programs. 
          Our trainers design custom routines combining cricket-specific drills and gym workouts.</p>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-success" data-bs-dismiss="modal">Close</button>
        </div>
      </div>
    </div>
  </div>

  <!-- Modal 3 -->
  <div class="modal fade" id="service3Modal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <div class="modal-header bg-success text-white">
          <h5 class="modal-title">Match Practice</h5>
          <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body">
          <p>Players get real match exposure through regular practice games and tournaments. 
          Focus is on improving decision-making, teamwork, and confidence under pressure.</p>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-success" data-bs-dismiss="modal">Close</button>
        </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
