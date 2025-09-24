<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Signup - Cricket Coaching Management System</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: #f8f9fa;
    }
    .signup-container {
      max-width: 400px;
      margin: 80px auto;
      padding: 30px;
      background: #fff;
      border-radius: 15px;
      box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.1);
    }
    .signup-container h2 {
      text-align: center;
      margin-bottom: 20px;
      font-weight: bold;
      color: #198754; /* cricket green */
    }
    .form-control {
      border-radius: 10px;
    }
    .btn-signup {
      width: 100%;
      border-radius: 10px;
    }
    .text-center a {
      text-decoration: none;
      color: #198754;
      font-weight: 500;
    }
    .text-center a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>

  <!-- Signup Form -->
  <div class="signup-container">
    <h2>Sign Up</h2>
    <form action="SignUp" method="post">
      <!-- Full Name -->
      <div class="mb-3">
        <label for="name" class="form-label">Full Name</label>
        <input type="text" name="name" class="form-control" id="name" placeholder="Enter your name" required>
      </div>
      <!-- Email -->
      <div class="mb-3">
        <label for="email" class="form-label">Email Address</label>
        <input type="email" name="email" class="form-control" id="email" placeholder="Enter your email" required>
      </div>
      <!-- Password -->
      <div class="mb-3">
        <label for="password" class="form-label">Password</label>
        <input type="password" name="password" class="form-control" id="password" placeholder="Enter password" required>
      </div>
   		<!-- Address -->
   		<div class="mb-3">
   		 <label for="address" class="form-label">Address</label>
   			<textarea rows="" cols="" class="form-control" id="address" name="address" placeholder="Enter Address here" required="required"></textarea>
   		</div>
      <!-- Signup Button -->
      <button type="submit" class="btn btn-success btn-signup">Create Account</button>
    </form>
    <p class="text-center mt-3">Already have an account? <a href="login.jsp">Login</a></p>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
