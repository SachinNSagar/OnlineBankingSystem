<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<c:set var="pageTitle"    value="Transactions"        scope="request"/>
<c:set var="pageSubtitle" value="Transaction history and management" scope="request"/>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Transactions — NexaBank</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="app-layout">
  <%@ include file="include/sidebar.jsp" %>
  <div class="main-content">
    <%@ include file="include/topbar.jsp" %>
    <div class="page-body">

      <c:if test="${param.success eq 'created'}"><div class="alert alert-success" data-auto-dismiss>&#10003; Transaction completed successfully.</div></c:if>
      <c:if test="${param.error eq 'insufficient_funds'}"><div class="alert alert-danger" data-auto-dismiss>&#9888; Insufficient funds.</div></c:if>
      <c:if test="${param.error eq 'invalid_amount'}"><div class="alert alert-danger" data-auto-dismiss>&#9888; Invalid amount.</div></c:if>

      <!-- Filter Bar -->
      <div class="filter-bar">
        <form method="get">
          <div class="filter-group">
            <label>Type</label>
            <select name="type">
              <option value="">All</option>
              <option value="deposit"    ${filterType eq 'deposit'    ? 'selected':''}> Deposit</option>
              <option value="withdrawal" ${filterType eq 'withdrawal' ? 'selected':''}> Withdrawal</option>
              <option value="transfer"   ${filterType eq 'transfer'   ? 'selected':''}> Transfer</option>
              <option value="payment"    ${filterType eq 'payment'    ? 'selected':''}> Payment</option>
            </select>
          </div>
          <div class="filter-group">
            <label>Status</label>
            <select name="status">
              <option value="">All</option>
              <option value="completed" ${filterStatus eq 'completed' ? 'selected':''}>Completed</option>
              <option value="pending"   ${filterStatus eq 'pending'   ? 'selected':''}>Pending</option>
              <option value="failed"    ${filterStatus eq 'failed'    ? 'selected':''}>Failed</option>
            </select>
          </div>
          <div class="filter-group">
            <label>From Date</label>
            <input type="date" name="startDate" value="${filterStartDate}">
          </div>
          <div class="filter-group">
            <label>To Date</label>
            <input type="date" name="endDate" value="${filterEndDate}">
          </div>
          <div class="filter-group">
            <label>Search</label>
            <input type="text" name="search" placeholder="Description or reference" value="${filterSearch}">
          </div>
          <div class="filter-group" style="justify-content:flex-end;">
            <label>&nbsp;</label>
            <button type="submit" class="btn btn-primary btn-sm">Apply</button>
          </div>
          <div class="filter-group" style="margin-left:auto;">
            <label>&nbsp;</label>
            <button type="button" class="btn btn-gold btn-sm" onclick="openModal('newTxModal')">+ New Transaction</button>
          </div>
        </form>
      </div>

      <!-- Transactions Table -->
      <div class="card">
        <div class="card-header">
          <h3>Transaction History (${transactions.size()} records)</h3>
        </div>
        <div class="table-wrapper">
          <table id="dataTable">
            <thead>
              <tr>
                <th>Reference</th>
                <th>Type</th>
                <th>Amount</th>
                <th>From Account</th>
                <th>To Account</th>
                <th>Description</th>
                <th>Date</th>
                <th>Status</th>
              </tr>
            </thead>
            <tbody>
              <c:choose>
                <c:when test="${empty transactions}">
                  <tr><td colspan="8" style="text-align:center; padding:30px; color:#999;">No transactions found.</td></tr>
                </c:when>
                <c:otherwise>
                  <c:forEach var="tx" items="${transactions}">
                    <tr>
                      <td style="font-family:monospace; font-size:0.78rem;">${tx.reference}</td>
                      <td><span class="badge badge-info">${tx.transactionTypeDisplay}</span></td>
                      <td class="fw-bold ${tx.transactionType eq 'deposit' ? 'text-success' : 'text-danger'}">
                        ${tx.formattedAmount}
                      </td>
                      <td style="font-family:monospace; font-size:0.78rem;">${tx.fromAccountNumber}</td>
                      <td style="font-family:monospace; font-size:0.78rem;">${tx.toAccountNumber != null ? tx.toAccountNumber : '—'}</td>
                      <td>${tx.description}</td>
                      <td style="font-size:0.78rem;">${tx.createdAt}</td>
                      <td>
                        <span class="badge ${tx.status eq 'completed' ? 'badge-success' : tx.status eq 'pending' ? 'badge-warning' : 'badge-danger'}">
                          ${tx.status}
                        </span>
                      </td>
                    </tr>
                  </c:forEach>
                </c:otherwise>
              </c:choose>
            </tbody>
          </table>
        </div>
      </div>

      <!-- New Transaction Modal -->
      <div id="newTxModal" class="modal-overlay">
        <div class="modal">
          <h3>New Transaction</h3>
          <form method="post" action="${pageContext.request.contextPath}/transactions">
            <input type="hidden" name="action" value="create">
            <div class="form-group">
              <label>From Account *</label>
              <select name="fromAccountId" class="form-control" required>
                <option value="">Select account...</option>
                <c:forEach var="acc" items="${userAccounts}">
                  <option value="${acc.id}">${acc.accountTypeDisplay} — ${acc.accountNumber} (${acc.formattedBalance})</option>
                </c:forEach>
              </select>
            </div>
            <div class="form-group">
              <label>Transaction Type *</label>
              <select name="transactionType" id="txType" class="form-control" required>
                <option value="deposit">Deposit</option>
                <option value="withdrawal">Withdrawal</option>
                <option value="transfer">Transfer</option>
                <option value="payment">Payment</option>
              </select>
            </div>
            <div class="form-group" id="toAccountGroup" style="display:none;">
              <label>To Account</label>
              <select name="toAccountId" class="form-control">
                <option value="">Select account...</option>
                <c:forEach var="acc" items="${userAccounts}">
                  <option value="${acc.id}">${acc.accountTypeDisplay} — ${acc.accountNumber}</option>
                </c:forEach>
              </select>
            </div>
            <div class="form-group">
              <label>Amount ($) *</label>
              <input type="number" name="amount" class="form-control" step="0.01" min="0.01" required placeholder="0.00">
            </div>
            <div class="form-group">
              <label>Description *</label>
              <input type="text" name="description" class="form-control" required placeholder="Transaction description">
            </div>
            <div class="modal-footer">
              <button type="button" class="btn btn-outline" onclick="closeModal('newTxModal')">Cancel</button>
              <button type="submit" class="btn btn-primary">Submit</button>
            </div>
          </form>
        </div>
      </div>

    </div>
  </div>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
