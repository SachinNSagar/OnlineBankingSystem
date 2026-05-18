<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Register — NexaBank</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-wrapper">
  <div class="auth-card" style="max-width:520px;">
    <div class="auth-logo">
      <h1>NEXA<span>BANK</span></h1>
      <p>Create your account</p>
    </div>

    <c:if test="${not empty error}">
      <div class="alert alert-danger">&#9888; ${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/register" method="post">
      <div style="display:grid; grid-template-columns:1fr 1fr; gap:16px;">
        <div class="form-group">
          <label>First Name *</label>
          <input type="text" name="firstName" class="form-control" required value="${param.firstName}">
        </div>
        <div class="form-group">
          <label>Last Name *</label>
          <input type="text" name="lastName" class="form-control" required value="${param.lastName}">
        </div>
      </div>
      <div class="form-group">
        <label>Username *</label>
        <input type="text" name="username" class="form-control" required value="${param.username}">
      </div>
      <div class="form-group">
        <label>Email Address *</label>
        <input type="email" name="email" class="form-control" required value="${param.email}">
      </div>
      <div class="form-group">
        <label>Phone Number</label>
        <input type="text" name="phone" class="form-control" value="${param.phone}">
      </div>
      <div style="display:grid; grid-template-columns:1fr 1fr; gap:16px;">
        <div class="form-group">
          <label>Password *</label>
          <input type="password" name="password" class="form-control" required minlength="8">
        </div>
        <div class="form-group">
          <label>Confirm Password *</label>
          <input type="password" name="confirmPassword" class="form-control" required>
        </div>
      </div>
      <p style="font-size:0.78rem; color:#666; margin-bottom:16px;">
        Password must be at least 8 characters with letters and digits.
      </p>
      <button type="submit" class="btn btn-primary btn-block">Create Account</button>
    </form>

    <p style="text-align:center; margin-top:20px; font-size:0.875rem;">
      Already have an account? <a href="${pageContext.request.contextPath}/login">Sign in</a>
    </p>
  </div>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
