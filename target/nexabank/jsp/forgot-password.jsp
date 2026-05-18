<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Forgot Password — NexaBank</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-wrapper">
  <div class="auth-card">
    <div class="auth-logo">
      <h1>NEXA<span>BANK</span></h1>
      <p>Password Recovery</p>
    </div>
    <h2>Forgot Password?</h2>
    <p class="subtitle">Enter your registered email and we'll send a reset link.</p>

    <c:if test="${not empty error}">
      <div class="alert alert-danger">&#9888; ${error}</div>
    </c:if>
    <c:if test="${not empty success}">
      <div class="alert alert-success">&#10003; ${success}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/forgot-password" method="post">
      <input type="hidden" name="action" value="request">
      <div class="form-group">
        <label>Email Address</label>
        <input type="email" name="email" class="form-control" required placeholder="your@email.com">
      </div>
      <button type="submit" class="btn btn-primary btn-block">Send Reset Link</button>
    </form>

    <p style="text-align:center; margin-top:20px; font-size:0.875rem;">
      <a href="${pageContext.request.contextPath}/login">&#8592; Back to Login</a>
    </p>
  </div>
</div>
</body>
</html>
