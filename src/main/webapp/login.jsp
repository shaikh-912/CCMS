<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login - Cricket Coaching Management System</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: #f8f9fa;
    }
    .login-container {
      max-width: 400px;
      margin: 80px auto;
      padding: 30px;
      background: #fff;
      border-radius: 15px;
      box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.1);
    }
    .login-container h2 {
      text-align: center;
      margin-bottom: 20px;
      font-weight: bold;
      color: #198754; /* cricket green */
    }
    .form-control {
      border-radius: 10px;
    }
    .btn-login {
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

  <!-- Login Form -->
  <div class="login-container">
  <%@include file="components/message.jsp" %>
    <h2>Login</h2>
    <form action="login" method="post">
 
      <!-- Email -->
       <div class="mb-3">
            <label class="form-label">User Type</label>
            <div class="form-check">
			  <input class="form-check-input" type="radio" name="Type" value="User" id="flexRadioDefault1" checked>
			  <label class="form-check-label" for="flexRadioDefault1">
			    User
			  </label>
			</div>
			  <div class="form-check">
			  <input class="form-check-input" type="radio" name="Type" value="Player" id="flexRadioDefault1">
			  <label class="form-check-label" for="flexRadioDefault1">
			    Player
			  </label>
			</div>
			<div class="form-check">
			  <input class="form-check-input" type="radio" name="Type" value="Coach" id="flexRadioDefault2" >
			  <label class="form-check-label" for="flexRadioDefault2">
			    Coach
			  </label>
			</div>
          </div>
      <div class="mb-3">
        <label for="email" class="form-label">Email Address</label>
        <input type="email" name="email" class="form-control" id="email" placeholder="Enter your email" required>
      </div>
      <!-- Password -->
      <div class="mb-3">
        <label for="password" class="form-label">Password</label>
        <input type="password" name="password" class="form-control" id="password" placeholder="Enter password" required>
      </div>
      <!-- Login Button -->
      <button type="submit" class="btn btn-success btn-login">Login</button>
    </form>
    <p class="text-center mt-3">Don't have an account? <a href="signup.jsp">Sign Up</a></p>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
