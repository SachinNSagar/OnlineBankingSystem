<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dashboard — NexaBank</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="app-layout">
  <%@ include file="include/sidebar.jsp" %>
  <div class="main-content">
    <%@ include file="include/topbar.jsp" %>
    <div class="page-body">

      <c:if test="${not empty error}">
        <div class="alert alert-danger">&#9888; ${error}</div>
      </c:if>
      <c:if test="${param.error eq 'unauthorized'}">
        <div class="alert alert-warning" data-auto-dismiss>Access denied.</div>
      </c:if>

      <!-- Stat Cards -->
      <div class="stats-grid">
        <div class="stat-card accent">
          <span class="stat-label">Net Balance</span>
          <span class="stat-value"><fmt:formatNumber value="${netBalance}" type="currency" currencySymbol="$"/></span>
          <span class="stat-icon">&#128178;</span>
        </div>
        <div class="stat-card">
          <span class="stat-label">Accounts</span>
          <span class="stat-value">${totalAccounts}</span>
          <span class="stat-icon">&#127968;</span>
        </div>
        <div class="stat-card">
          <span class="stat-label">Transactions</span>
          <span class="stat-value">${totalTx}</span>
          <span class="stat-icon">&#8644;</span>
        </div>
        <c:if test="${loggedUser.admin}">
        <div class="stat-card">
          <span class="stat-label">Total Users</span>
          <span class="stat-value">${totalUsers}</span>
          <span class="stat-icon">&#128100;</span>
        </div>
        </c:if>
        <div class="stat-card">
          <span class="stat-label">Total Deposits</span>
          <span class="stat-value text-success"><fmt:formatNumber value="${totalDeposits}" type="currency" currencySymbol="$"/></span>
          <span class="stat-icon">&#8593;</span>
        </div>
        <div class="stat-card">
          <span class="stat-label">Total Withdrawals</span>
          <span class="stat-value text-danger"><fmt:formatNumber value="${totalWithdrawals}" type="currency" currencySymbol="$"/></span>
          <span class="stat-icon">&#8595;</span>
        </div>
      </div>

      <!-- Recent Transactions -->
      <div class="card">
        <div class="card-header">
          <h3>Recent Transactions</h3>
          <a href="${pageContext.request.contextPath}/transactions" class="btn btn-outline btn-sm">View All</a>
        </div>
        <div class="table-wrapper">
          <table>
            <thead>
              <tr>
                <th>Reference</th>
                <th>Type</th>
                <th>Amount</th>
                <th>Description</th>
                <th>Date</th>
                <th>Status</th>
              </tr>
            </thead>
            <tbody>
              <c:choose>
                <c:when test="${empty recentTx}">
                  <tr><td colspan="6" style="text-align:center; padding:30px; color:#999;">No transactions yet.</td></tr>
                </c:when>
                <c:otherwise>
                  <c:forEach var="tx" items="${recentTx}">
                    <tr>
                      <td style="font-family:monospace; font-size:0.8rem;">${tx.reference}</td>
                      <td><span class="badge badge-info">${tx.transactionTypeDisplay}</span></td>
                      <td class="fw-bold ${tx.transactionType eq 'deposit' ? 'text-success' : 'text-danger'}">
                        ${tx.formattedAmount}
                      </td>
                      <td>${tx.description}</td>
                      <td style="font-size:0.8rem;">${tx.createdAt}</td>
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

    </div>
  </div>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
