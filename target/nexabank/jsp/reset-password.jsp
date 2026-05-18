<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Reset Password — NexaBank</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-wrapper">
  <div class="auth-card">
    <div class="auth-logo">
      <h1>NEXA<span>BANK</span></h1>
      <p>Set New Password</p>
    </div>
    <h2>Reset Password</h2>
    <p class="subtitle">Enter your new password below.</p>

    <c:if test="${not empty error}">
      <div class="alert alert-danger">&#9888; ${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/forgot-password" method="post">
      <input type="hidden" name="action" value="reset">
      <input type="hidden" name="token"  value="${token}">
      <div class="form-group">
        <label>New Password</label>
        <input type="password" name="password" class="form-control" required minlength="8">
      </div>
      <div class="form-group">
        <label>Confirm New Password</label>
        <input type="password" name="confirmPassword" class="form-control" required>
      </div>
      <button type="submit" class="btn btn-primary btn-block">Reset Password</button>
    </form>
  </div>
</div>
</body>
</html>
