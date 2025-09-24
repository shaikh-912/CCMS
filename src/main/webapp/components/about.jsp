<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>About Us - Cricket Coaching Management System</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    .about-section {
      padding: 60px 0;
      background: #f8f9fa;
    }
    .about-section h2 {
      font-weight: bold;
      color: #198754; /* cricket green */
      margin-bottom: 20px;
    }
    .about-section p {
      font-size: 1.1rem;
      line-height: 1.7;
    }
    .about-img {
      border-radius: 15px;
      box-shadow: 0px 6px 15px rgba(0, 0, 0, 0.1);
    }
  </style>
</head>
<body>

  <!-- About Us Section -->
  <section class="about-section">
    <div class="container">
      <div class="row align-items-center">
        
        <!-- Text Content -->
        <div class="col-md-6">
          <h2>About Us</h2>
          <p>
            Welcome to the <strong>Cricket Coaching Management System</strong>, your trusted platform for managing 
            cricket coaching programs effectively. Our mission is to bridge the gap between passionate players 
            and professional coaches by offering a streamlined system for training, performance tracking, and 
            practice matches.
          </p>
          <p>
            With certified coaches, modern facilities, and a player-first approach, we are committed to nurturing 
            talent and helping players achieve their full potential. Whether you’re a beginner or an advanced player, 
            our system ensures you get the best guidance and opportunities to grow.
          </p>
        </div>

        <!-- Image -->
        <div class="col-md-6 text-center">
          <img src="images/cricket.jpg" alt="Cricket Coaching" class="img-fluid about-img">
        </div>

      </div>
    </div>
  </section>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
