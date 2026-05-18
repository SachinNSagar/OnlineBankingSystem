<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="pageTitle"    value="My Profile"      scope="request"/>
<c:set var="pageSubtitle" value="Manage your account settings" scope="request"/>
<c:set var="loggedUser"   value="${sessionScope.loggedUser}"/>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Profile — NexaBank</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="app-layout">
  <%@ include file="include/sidebar.jsp" %>
  <div class="main-content">
    <%@ include file="include/topbar.jsp" %>
    <div class="page-body">

      <c:if test="${not empty success}"><div class="alert alert-success" data-auto-dismiss>&#10003; ${success}</div></c:if>
      <c:if test="${not empty error}"><div class="alert alert-danger" data-auto-dismiss>&#9888; ${error}</div></c:if>

      <div style="display:grid; grid-template-columns:1fr 1fr; gap:24px;">

        <!-- Profile Info -->
        <div class="card">
          <div class="card-header"><h3>Personal Information</h3></div>
          <div class="card-body">
            <form method="post" action="${pageContext.request.contextPath}/profile">
              <input type="hidden" name="action" value="updateProfile">
              <div class="form-group">
                <label>First Name</label>
                <input type="text" name="firstName" class="form-control" value="${loggedUser.firstName}" required>
              </div>
              <div class="form-group">
                <label>Last Name</label>
                <input type="text" name="lastName" class="form-control" value="${loggedUser.lastName}" required>
              </div>
              <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" class="form-control" value="${loggedUser.email}" required>
              </div>
              <div class="form-group">
                <label>Phone</label>
                <input type="text" name="phone" class="form-control" value="${loggedUser.phone}">
              </div>
              <div class="form-group">
                <label>Username</label>
                <input type="text" class="form-control" value="${loggedUser.username}" disabled>
              </div>
              <div class="form-group">
                <label>Role</label>
                <input type="text" class="form-control" value="${loggedUser.role}" disabled>
              </div>
              <button type="submit" class="btn btn-primary">Save Changes</button>
            </form>
          </div>
        </div>

        <!-- Change Password -->
        <div class="card">
          <div class="card-header"><h3>Change Password</h3></div>
          <div class="card-body">
            <form method="post" action="${pageContext.request.contextPath}/profile">
              <input type="hidden" name="action" value="changePassword">
              <div class="form-group">
                <label>Current Password</label>
                <input type="password" name="currentPassword" class="form-control" required>
              </div>
              <div class="form-group">
                <label>New Password</label>
                <input type="password" name="newPassword" class="form-control" required minlength="8">
              </div>
              <div class="form-group">
                <label>Confirm New Password</label>
                <input type="password" name="confirmPassword" class="form-control" required>
              </div>
              <p style="font-size:0.78rem; color:#999; margin-bottom:12px;">Min 8 characters with letters and digits.</p>
              <button type="submit" class="btn btn-primary">Change Password</button>
            </form>
          </div>
        </div>

      </div>
    </div>
  </div>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
