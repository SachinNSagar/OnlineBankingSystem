<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:set var="pageTitle"    value="${pageTitle    != null ? pageTitle    : 'Dashboard'}" />
<c:set var="pageSubtitle" value="${pageSubtitle != null ? pageSubtitle : 'Welcome to NexaBank'}" />
<div class="topbar">
  <div class="topbar-title">
    <h2>${pageTitle}</h2>
    <p>${pageSubtitle}</p>
  </div>
  <div style="display:flex; align-items:center; gap:16px;">
    <span style="font-size:0.85rem; color:#666;">
      ${sessionScope.loggedUser.fullName}
      <span style="color:#c9a84c; font-weight:700; text-transform:uppercase; font-size:0.7rem; margin-left:6px;">${sessionScope.loggedUser.role}</span>
    </span>
  </div>
</div>
