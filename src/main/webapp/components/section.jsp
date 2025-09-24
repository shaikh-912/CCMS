<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Cricket Coaching Management System</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    .hero {
      background:green;
      filter:blur(70%);
      height: 100vh; /* Full screen */
      position: relative;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      text-align: center;
    }
    .hero::before {
      content: "";
      position: absolute;
      top: 0; left: 0;
      width: 100%; height: 100%;
      background: rgba(0, 0, 0, 0.6); /* dark overlay */
    }
    .hero-content {
      position: relative;
      z-index: 1;
    }
    .hero h1 {
      font-size: 3rem;
      font-weight: bold;
    }
    .hero p {
      font-size: 1.2rem;
      margin-bottom: 20px;
    }
  </style>
</head>
<body>

  <!-- Hero Section -->
  <section class="hero">
    <div class="hero-content">
      <h1>🏏 Welcome to Cricket Coaching Academy</h1>
      <p>Train like a pro with expert coaches and structured programs</p>
      <a href="#" id="getStartedBtn" class="btn btn-success btn-lg">Get Started</a>
    </div>
  </section>
<!-- Optional: Welcome Modal -->
<div class="modal fade" id="welcomeModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Welcome to Cricket Academy!</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        Explore our services, meet our professional coaches, and start your cricket journey today!
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-success" data-bs-dismiss="modal">Let’s Go!</button>
      </div>
    </div>
  </div>
</div>
  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  
<script>
  const getStartedBtn = document.getElementById('getStartedBtn');

  getStartedBtn.addEventListener('click', function(e){
    e.preventDefault();

    // Show modal
    const modal = new bootstrap.Modal(document.getElementById('welcomeModal'));
    modal.show();

    // Redirect to services page after 1.5s
    setTimeout(() => {
      window.location.href = 'components/service.jsp';
    }, 1500);
  });
</script>
</body>
</html>

</html>