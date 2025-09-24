<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Cricket Coaching Management System</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    .navbar-brand {
      font-weight: bold;
      font-size: 1.5rem;
      color: #198754 !important; /* Cricket green */
    }
    .nav-link {
      font-weight: 500;
    }
    .btn-login {
      margin-right: 10px;
    }
    li{
    	font-weight: bolder;
    }
  </style>
</head>
<body>

  <!-- Navbar Start -->
  <nav class="navbar navbar-expand-lg navbar-light bg-light shadow-sm">
    <div class="container">
      <!-- Logo / Brand -->
      <a class="navbar-brand" href="#">🏏 Cricket Academy</a>

      <!-- Toggle for mobile -->
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>

      <!-- Menu Items -->
      <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav mx-auto">
          <li class="nav-item"><a class="nav-link active" href="#">HOME</a></li>
          <li class="nav-item"><a class="nav-link" href="components/service.jsp">SERVICES</a></li>
          <li class="nav-item"><a class="nav-link" href="components/coach.jsp">COACHES</a></li>
          <li class="nav-item"><a class="nav-link" href="components/about.jsp">ABOUT US</a></li>
          <li class="nav-item"><a class="nav-link" href="components/contact.jsp">CONTACT US</a></li>
        </ul>

        <!-- Login & Signup Buttons -->
        <div class="d-flex">
         <a href="login.jsp"> <button class="btn btn-outline-success btn-login">Login</button></a>
          <a href="signup.jsp"><button class="btn btn-success">Sign Up</button></a>
        </div>
      </div>
    </div>
  </nav>
  <!-- Navbar End -->

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
