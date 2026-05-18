<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login — NexaBank</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-wrapper">
  <div class="auth-card">
    <div class="auth-logo">
      <h1>NEXA<span>BANK</span></h1>
      <p>Online Banking System</p>
    </div>

    <h2>Welcome Back</h2>
    <p class="subtitle">Sign in to your account</p>

    <c:if test="${not empty error}">
      <div class="alert alert-danger" data-auto-dismiss>&#9888; ${error}</div>
    </c:if>
    <c:if test="${param.success eq 'registered'}">
      <div class="alert alert-success" data-auto-dismiss>&#10003; Registration successful! Please log in.</div>
    </c:if>
    <c:if test="${param.success eq 'logged_out'}">
      <div class="alert alert-info" data-auto-dismiss>You have been logged out.</div>
    </c:if>
    <c:if test="${param.success eq 'password_reset'}">
      <div class="alert alert-success" data-auto-dismiss>&#10003; Password reset! Please log in with your new password.</div>
    </c:if>
    <c:if test="${param.error eq 'session_expired'}">
      <div class="alert alert-warning" data-auto-dismiss>&#9888; Your session expired. Please log in again.</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/login" method="post" autocomplete="on">
      <div class="form-group">
        <label for="username">Username or Email</label>
        <input type="text" id="username" name="username" class="form-control"
               placeholder="Enter your username or email" required autofocus
               value="${param.username}">
      </div>
      <div class="form-group">
        <label for="password">Password</label>
        <input type="password" id="password" name="password" class="form-control"
               placeholder="Enter your password" required>
      </div>
      <button type="submit" class="btn btn-primary btn-block" style="margin-top:8px;">Sign In</button>
    </form>

    <div style="margin-top:20px; text-align:center; font-size:0.875rem;">
      <a href="${pageContext.request.contextPath}/forgot-password">Forgot your password?</a>
      <span style="color:#ccc; margin:0 10px;">|</span>
      <a href="${pageContext.request.contextPath}/register">Create an account</a>
    </div>
  </div>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
