<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="pageTitle"    value="User Management"  scope="request"/>
<c:set var="pageSubtitle" value="Create, edit, and manage user accounts" scope="request"/>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Users — NexaBank Admin</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="app-layout">
  <%@ include file="../include/sidebar.jsp" %>
  <div class="main-content">
    <%@ include file="../include/topbar.jsp" %>
    <div class="page-body">

      <c:if test="${param.success eq 'created'}"><div class="alert alert-success" data-auto-dismiss>&#10003; User created.</div></c:if>
      <c:if test="${param.success eq 'updated'}"><div class="alert alert-success" data-auto-dismiss>&#10003; User updated.</div></c:if>
      <c:if test="${param.success eq 'deleted'}"><div class="alert alert-success" data-auto-dismiss>&#10003; User deleted.</div></c:if>
      <c:if test="${not empty error}"><div class="alert alert-danger" data-auto-dismiss>&#9888; ${error}</div></c:if>

      <!-- Filter -->
      <div class="filter-bar">
        <form method="get">
          <div class="filter-group">
            <label>Search</label>
            <input type="text" name="search" placeholder="Name, username, email" value="${filterSearch}">
          </div>
          <div class="filter-group">
            <label>Role</label>
            <select name="role">
              <option value="">All Roles</option>
              <option value="admin" ${filterRole eq 'admin' ? 'selected':''}>Admin</option>
              <option value="user"  ${filterRole eq 'user'  ? 'selected':''}>User</option>
            </select>
          </div>
          <div class="filter-group">
            <label>Status</label>
            <select name="status">
              <option value="">All Status</option>
              <option value="active"    ${filterStatus eq 'active'    ? 'selected':''}>Active</option>
              <option value="inactive"  ${filterStatus eq 'inactive'  ? 'selected':''}>Inactive</option>
              <option value="suspended" ${filterStatus eq 'suspended' ? 'selected':''}>Suspended</option>
            </select>
          </div>
          <div class="filter-group" style="justify-content:flex-end;">
            <label>&nbsp;</label>
            <button type="submit" class="btn btn-primary btn-sm">Search</button>
          </div>
          <div class="filter-group" style="margin-left:auto;">
            <label>&nbsp;</label>
            <button type="button" class="btn btn-gold btn-sm" onclick="openModal('createUserModal')">+ New User</button>
          </div>
        </form>
      </div>

      <!-- Users Table -->
      <div class="card">
        <div class="table-wrapper">
          <table id="dataTable">
            <thead>
              <tr>
                <th>#</th>
                <th>Name</th>
                <th>Username</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Role</th>
                <th>Status</th>
                <th>Created</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>
              <c:choose>
                <c:when test="${empty users}">
                  <tr><td colspan="9" style="text-align:center;padding:30px;color:#999;">No users found.</td></tr>
                </c:when>
                <c:otherwise>
                  <c:forEach var="u" items="${users}" varStatus="s">
                    <tr>
                      <td>${s.index + 1}</td>
                      <td class="fw-bold">${u.fullName}</td>
                      <td style="font-family:monospace;">${u.username}</td>
                      <td>${u.email}</td>
                      <td>${u.phone}</td>
                      <td><span class="badge ${u.role eq 'admin' ? 'badge-gold' : 'badge-info'}">${u.role}</span></td>
                      <td><span class="badge ${u.status eq 'active' ? 'badge-success' : 'badge-danger'}">${u.status}</span></td>
                      <td style="font-size:0.78rem;">${u.createdAt}</td>
                      <td>
                        <button class="btn btn-outline btn-sm" onclick="openEditUser(${u.id},'${u.firstName}','${u.lastName}','${u.email}','${u.phone}','${u.role}','${u.status}')">Edit</button>
                        <form id="delUser${u.id}" method="post" action="${pageContext.request.contextPath}/users" style="display:inline;">
                          <input type="hidden" name="action" value="delete">
                          <input type="hidden" name="id" value="${u.id}">
                          <button type="button" class="btn btn-danger btn-sm" onclick="confirmDelete('delUser${u.id}','Delete user ${u.fullName}?')">Delete</button>
                        </form>
                      </td>
                    </tr>
                  </c:forEach>
                </c:otherwise>
              </c:choose>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Create User Modal -->
      <div id="createUserModal" class="modal-overlay">
        <div class="modal">
          <h3>Create New User</h3>
          <form method="post" action="${pageContext.request.contextPath}/users">
            <input type="hidden" name="action" value="create">
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
              <div class="form-group"><label>First Name *</label><input type="text" name="firstName" class="form-control" required></div>
              <div class="form-group"><label>Last Name *</label><input type="text" name="lastName" class="form-control" required></div>
            </div>
            <div class="form-group"><label>Username *</label><input type="text" name="username" class="form-control" required></div>
            <div class="form-group"><label>Email *</label><input type="email" name="email" class="form-control" required></div>
            <div class="form-group"><label>Phone</label><input type="text" name="phone" class="form-control"></div>
            <div class="form-group"><label>Password *</label><input type="password" name="password" class="form-control" required minlength="8"></div>
            <div class="form-group">
              <label>Role</label>
              <select name="role" class="form-control">
                <option value="user">User</option>
                <option value="admin">Admin</option>
              </select>
            </div>
            <div class="modal-footer">
              <button type="button" class="btn btn-outline" onclick="closeModal('createUserModal')">Cancel</button>
              <button type="submit" class="btn btn-primary">Create User</button>
            </div>
          </form>
        </div>
      </div>

      <!-- Edit User Modal -->
      <div id="editUserModal" class="modal-overlay">
        <div class="modal">
          <h3>Edit User</h3>
          <form method="post" action="${pageContext.request.contextPath}/users">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" id="editUserId">
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
              <div class="form-group"><label>First Name</label><input type="text" name="firstName" id="editFirstName" class="form-control" required></div>
              <div class="form-group"><label>Last Name</label><input type="text" name="lastName" id="editLastName" class="form-control" required></div>
            </div>
            <div class="form-group"><label>Email</label><input type="email" name="email" id="editEmail" class="form-control" required></div>
            <div class="form-group"><label>Phone</label><input type="text" name="phone" id="editPhone" class="form-control"></div>
            <div class="form-group"><label>New Password (leave blank to keep)</label><input type="password" name="newPassword" class="form-control"></div>
            <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
              <div class="form-group">
                <label>Role</label>
                <select name="role" id="editRole" class="form-control">
                  <option value="user">User</option>
                  <option value="admin">Admin</option>
                </select>
              </div>
              <div class="form-group">
                <label>Status</label>
                <select name="status" id="editStatus" class="form-control">
                  <option value="active">Active</option>
                  <option value="inactive">Inactive</option>
                  <option value="suspended">Suspended</option>
                </select>
              </div>
            </div>
            <div class="modal-footer">
              <button type="button" class="btn btn-outline" onclick="closeModal('editUserModal')">Cancel</button>
              <button type="submit" class="btn btn-primary">Save Changes</button>
            </div>
          </form>
        </div>
      </div>

    </div>
  </div>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
<script>
function openEditUser(id,fn,ln,email,phone,role,status){
  document.getElementById('editUserId').value=id;
  document.getElementById('editFirstName').value=fn;
  document.getElementById('editLastName').value=ln;
  document.getElementById('editEmail').value=email;
  document.getElementById('editPhone').value=phone;
  document.getElementById('editRole').value=role;
  document.getElementById('editStatus').value=status;
  openModal('editUserModal');
}
</script>
</body>
</html>
