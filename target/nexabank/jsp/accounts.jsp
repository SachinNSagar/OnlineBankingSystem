<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<c:set var="pageTitle"    value="Accounts"       scope="request"/>
<c:set var="pageSubtitle" value="Manage bank accounts" scope="request"/>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Accounts — NexaBank</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="app-layout">
  <%@ include file="include/sidebar.jsp" %>
  <div class="main-content">
    <%@ include file="include/topbar.jsp" %>
    <div class="page-body">

      <c:if test="${param.success eq 'created'}"><div class="alert alert-success" data-auto-dismiss>&#10003; Account created successfully.</div></c:if>
      <c:if test="${param.success eq 'updated'}"><div class="alert alert-success" data-auto-dismiss>&#10003; Account updated.</div></c:if>
      <c:if test="${param.success eq 'deleted'}"><div class="alert alert-success" data-auto-dismiss>&#10003; Account deleted.</div></c:if>
      <c:if test="${param.error eq 'unauthorized'}"><div class="alert alert-danger" data-auto-dismiss>&#9888; Unauthorized action.</div></c:if>

      <!-- Filter -->
      <div class="filter-bar">
        <form method="get">
          <div class="filter-group">
            <label>Type</label>
            <select name="type" class="form-control">
              <option value="">All Types</option>
              <option value="checking"  ${filterType eq 'checking'  ? 'selected' : ''}>Checking</option>
              <option value="savings"   ${filterType eq 'savings'   ? 'selected' : ''}>Savings</option>
              <option value="loan"      ${filterType eq 'loan'      ? 'selected' : ''}>Loan</option>
              <option value="credit"    ${filterType eq 'credit'    ? 'selected' : ''}>Credit</option>
            </select>
          </div>
          <div class="filter-group">
            <label>Status</label>
            <select name="status" class="form-control">
              <option value="">All Status</option>
              <option value="active"   ${filterStatus eq 'active'   ? 'selected' : ''}>Active</option>
              <option value="inactive" ${filterStatus eq 'inactive' ? 'selected' : ''}>Inactive</option>
              <option value="frozen"   ${filterStatus eq 'frozen'   ? 'selected' : ''}>Frozen</option>
            </select>
          </div>
          <div class="filter-group" style="justify-content:flex-end;">
            <label>&nbsp;</label>
            <button type="submit" class="btn btn-primary btn-sm">Filter</button>
          </div>
          <div class="filter-group" style="justify-content:flex-end; margin-left:auto;">
            <label>&nbsp;</label>
            <button type="button" class="btn btn-gold btn-sm" onclick="openModal('createAccountModal')">+ New Account</button>
          </div>
        </form>
      </div>

      <!-- Account Cards -->
      <div class="account-cards">
        <c:choose>
          <c:when test="${empty accounts}">
            <p style="color:#999; padding:20px;">No accounts found.</p>
          </c:when>
          <c:otherwise>
            <c:forEach var="acc" items="${accounts}">
              <div class="account-card">
                <div class="acc-type">${acc.accountTypeDisplay} Account</div>
                <div class="acc-number">**** **** ${acc.accountNumber.substring(acc.accountNumber.length()-4)}</div>
                <div class="acc-balance"><fmt:formatNumber value="${acc.balance}" type="currency" currencySymbol="$"/></div>
                <div class="acc-currency">${acc.currency} &bull;
                  <span class="badge ${acc.status eq 'active' ? 'badge-success' : 'badge-warning'}">${acc.status}</span>
                </div>
                <div class="acc-actions">
                  <a href="${pageContext.request.contextPath}/generate-pdf?accountId=${acc.id}" class="btn btn-gold btn-sm" target="_blank">&#128462; Statement</a>
                  <button class="btn btn-outline btn-sm"
                    onclick="populateModal('editAccountModal',{id:'${acc.id}',status:'${acc.status}',interestRate:'${acc.interestRate}',creditLimit:'${acc.creditLimit}'})">
                    Edit
                  </button>
                  <form id="delAcc${acc.id}" method="post" action="${pageContext.request.contextPath}/accounts" style="display:inline;">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="id" value="${acc.id}">
                    <button type="button" class="btn btn-danger btn-sm" onclick="confirmDelete('delAcc${acc.id}')">Delete</button>
                  </form>
                </div>
                <c:if test="${loggedUser.admin}">
                  <div style="margin-top:8px; font-size:0.75rem; color:rgba(255,255,255,.5);">Owner: ${acc.ownerName}</div>
                </c:if>
              </div>
            </c:forEach>
          </c:otherwise>
        </c:choose>
      </div>

      <!-- Create Modal -->
      <div id="createAccountModal" class="modal-overlay">
        <div class="modal">
          <h3>Open New Account</h3>
          <form method="post" action="${pageContext.request.contextPath}/accounts">
            <input type="hidden" name="action" value="create">
            <div class="form-group">
              <label>Account Type *</label>
              <select name="accountType" class="form-control" required>
                <option value="checking">Checking</option>
                <option value="savings">Savings</option>
                <option value="loan">Loan</option>
                <option value="credit">Credit</option>
              </select>
            </div>
            <div class="form-group">
              <label>Initial Balance ($)</label>
              <input type="number" name="initialBalance" class="form-control" step="0.01" min="0" placeholder="0.00">
            </div>
            <div class="form-group">
              <label>Interest Rate (%)</label>
              <input type="number" name="interestRate" class="form-control" step="0.01" min="0" placeholder="e.g. 3.5">
            </div>
            <div class="modal-footer">
              <button type="button" class="btn btn-outline" onclick="closeModal('createAccountModal')">Cancel</button>
              <button type="submit" class="btn btn-primary">Create Account</button>
            </div>
          </form>
        </div>
      </div>

      <!-- Edit Modal -->
      <div id="editAccountModal" class="modal-overlay">
        <div class="modal">
          <h3>Edit Account</h3>
          <form method="post" action="${pageContext.request.contextPath}/accounts">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" id="editAccId">
            <div class="form-group">
              <label>Status</label>
              <select name="status" class="form-control">
                <option value="active">Active</option>
                <option value="inactive">Inactive</option>
                <option value="frozen">Frozen</option>
                <option value="closed">Closed</option>
              </select>
            </div>
            <div class="form-group">
              <label>Interest Rate (%)</label>
              <input type="number" name="interestRate" class="form-control" step="0.01" min="0">
            </div>
            <div class="modal-footer">
              <button type="button" class="btn btn-outline" onclick="closeModal('editAccountModal')">Cancel</button>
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
function populateModal(modalId, data) {
  document.getElementById('editAccId').value = data.id;
  var modal = document.getElementById(modalId);
  Object.keys(data).forEach(function(k){
    var el = modal.querySelector('[name="'+k+'"]');
    if(el) el.value = data[k] || '';
  });
  openModal(modalId);
}
</script>
</body>
</html>
