<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Access Denied | RentEase</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

  <style>
    body {
      background-color: #f8f9fa;
      font-family: 'Segoe UI', sans-serif;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      text-align: center;
    }

    .error-box {
      background: white;
      padding: 40px;
      border-radius: 10px;
      box-shadow: 0 0 20px rgba(0, 0, 0, 0.05);
    }

    .error-box i {
      font-size: 3rem;
      color: #dc3545;
    }

    .error-box h1 {
      font-size: 2rem;
      margin: 20px 0 10px;
    }

    .error-box p {
      font-size: 1rem;
      color: #6c757d;
    }

    .error-box a {
      margin-top: 20px;
      display: inline-block;
    }
  </style>
</head>
<body>

<div class="error-box">
  <i class="bi bi-exclamation-triangle-fill"></i>
  <h1>Access Denied</h1>
  <p>You are not authorized to view this page.</p>
  <a href="login.jsp" class="btn btn-primary mt-3"><i class="bi bi-box-arrow-in-right"></i> Go to Login</a>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
