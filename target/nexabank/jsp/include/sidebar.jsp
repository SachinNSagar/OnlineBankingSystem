<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="loggedUser" value="${sessionScope.loggedUser}" />
<nav class="sidebar">
  <div class="sidebar-logo">
    <h1>NEXA<span>BANK</span></h1>
    <p>Online Banking System</p>
  </div>

  <div class="sidebar-nav">
    <span class="nav-section">Main</span>
    <a href="${pageContext.request.contextPath}/dashboard" class="nav-link">
      <svg fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"/></svg>
      Dashboard
    </a>
    <a href="${pageContext.request.contextPath}/accounts" class="nav-link">
      <svg fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 10h18M7 15h1m4 0h1m-7 4h12a3 3 0 003-3V8a3 3 0 00-3-3H6a3 3 0 00-3 3v8a3 3 0 003 3z"/></svg>
      Accounts
    </a>
    <a href="${pageContext.request.contextPath}/transactions" class="nav-link">
      <svg fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7h12m0 0l-4-4m4 4l-4 4m0 6H4m0 0l4 4m-4-4l4-4"/></svg>
      Transactions
    </a>
    <a href="${pageContext.request.contextPath}/profile" class="nav-link">
      <svg fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/></svg>
      My Profile
    </a>

    <c:if test="${loggedUser.admin}">
      <span class="nav-section">Admin</span>
      <a href="${pageContext.request.contextPath}/users" class="nav-link">
        <svg fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"/></svg>
        Manage Users
      </a>
      <a href="${pageContext.request.contextPath}/reports" class="nav-link">
        <svg fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 17v-2m3 2v-4m3 4v-6m2 10H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/></svg>
        Reports
      </a>
    </c:if>
  </div>

  <div class="sidebar-footer">
    <div class="user-info">
      <div class="user-avatar">
        ${loggedUser != null ? loggedUser.firstName.charAt(0) : 'U'}${loggedUser != null ? loggedUser.lastName.charAt(0) : ''}
      </div>
      <div>
        <div class="user-name">${loggedUser.fullName}</div>
        <div class="user-role">${loggedUser.role}</div>
      </div>
    </div>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline btn-sm w-100">Sign Out</a>
  </div>
</nav>
