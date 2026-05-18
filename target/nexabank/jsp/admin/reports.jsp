<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<c:set var="pageTitle"    value="System Reports"  scope="request"/>
<c:set var="pageSubtitle" value="Analytics and financial overview" scope="request"/>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Reports — NexaBank Admin</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="app-layout">
  <%@ include file="../include/sidebar.jsp" %>
  <div class="main-content">
    <%@ include file="../include/topbar.jsp" %>
    <div class="page-body">

      <!-- Summary Stats -->
      <div class="stats-grid">
        <div class="stat-card accent">
          <span class="stat-label">Total System Balance</span>
          <span class="stat-value"><fmt:formatNumber value="${totalBalance}" type="currency" currencySymbol="$"/></span>
        </div>
        <div class="stat-card">
          <span class="stat-label">Total Users</span>
          <span class="stat-value">${totalUsers}</span>
        </div>
        <div class="stat-card">
          <span class="stat-label">Total Accounts</span>
          <span class="stat-value">${totalAccounts}</span>
        </div>
        <div class="stat-card">
          <span class="stat-label">Active Accounts</span>
          <span class="stat-value">${activeAccounts}</span>
        </div>
        <div class="stat-card">
          <span class="stat-label">Total Transactions</span>
          <span class="stat-value">${totalTx}</span>
        </div>
        <div class="stat-card">
          <span class="stat-label">Pending Transactions</span>
          <span class="stat-value text-warning">${pendingTx}</span>
        </div>
      </div>

      <!-- Transaction Breakdown -->
      <div class="card" style="margin-top:0;">
        <div class="card-header"><h3>Transaction Volume Breakdown</h3></div>
        <div class="card-body">
          <div style="display:grid; grid-template-columns: repeat(4,1fr); gap:20px;">
            <div style="text-align:center; padding:20px; border:1px solid #e5e7eb; border-radius:10px;">
              <div style="font-size:2rem; margin-bottom:8px;">&#8593;</div>
              <div style="font-size:0.8rem; color:#666; font-weight:600; text-transform:uppercase;">Deposits</div>
              <div style="font-size:1.5rem; font-weight:800; color:#198754;">
                <fmt:formatNumber value="${totalDeposits}" type="currency" currencySymbol="$"/>
              </div>
            </div>
            <div style="text-align:center; padding:20px; border:1px solid #e5e7eb; border-radius:10px;">
              <div style="font-size:2rem; margin-bottom:8px;">&#8595;</div>
              <div style="font-size:0.8rem; color:#666; font-weight:600; text-transform:uppercase;">Withdrawals</div>
              <div style="font-size:1.5rem; font-weight:800; color:#dc3545;">
                <fmt:formatNumber value="${totalWithdrawals}" type="currency" currencySymbol="$"/>
              </div>
            </div>
            <div style="text-align:center; padding:20px; border:1px solid #e5e7eb; border-radius:10px;">
              <div style="font-size:2rem; margin-bottom:8px;">&#8644;</div>
              <div style="font-size:0.8rem; color:#666; font-weight:600; text-transform:uppercase;">Transfers</div>
              <div style="font-size:1.5rem; font-weight:800; color:#1a2a4a;">
                <fmt:formatNumber value="${totalTransfers}" type="currency" currencySymbol="$"/>
              </div>
            </div>
            <div style="text-align:center; padding:20px; border:1px solid #e5e7eb; border-radius:10px;">
              <div style="font-size:2rem; margin-bottom:8px;">&#128179;</div>
              <div style="font-size:0.8rem; color:#666; font-weight:600; text-transform:uppercase;">Payments</div>
              <div style="font-size:1.5rem; font-weight:800; color:#c9a84c;">
                <fmt:formatNumber value="${totalPayments}" type="currency" currencySymbol="$"/>
              </div>
            </div>
          </div>

          <div style="margin-top:28px; padding:20px; background:#f8f9fa; border-radius:10px;">
            <h4 style="color:#1a2a4a; margin-bottom:16px;">System Health Summary</h4>
            <table style="width:100%; border-collapse:collapse; font-size:0.875rem;">
              <tr style="border-bottom:1px solid #dee2e6;">
                <td style="padding:10px; font-weight:600;">Account Utilization Rate</td>
                <td style="padding:10px;">
                  <c:if test="${totalAccounts > 0}">
                    <fmt:formatNumber value="${activeAccounts * 100 / totalAccounts}" maxFractionDigits="1"/>%
                    active of ${totalAccounts} total accounts
                  </c:if>
                </td>
              </tr>
              <tr style="border-bottom:1px solid #dee2e6;">
                <td style="padding:10px; font-weight:600;">Net Cash Flow</td>
                <td style="padding:10px; color:#198754; font-weight:700;">
                  <fmt:formatNumber value="${totalDeposits - totalWithdrawals}" type="currency" currencySymbol="$"/>
                </td>
              </tr>
              <tr>
                <td style="padding:10px; font-weight:600;">Pending Transaction Rate</td>
                <td style="padding:10px;">
                  <c:if test="${totalTx > 0}">
                    <fmt:formatNumber value="${pendingTx * 100 / totalTx}" maxFractionDigits="1"/>%
                    (${pendingTx} of ${totalTx} transactions)
                  </c:if>
                </td>
              </tr>
            </table>
          </div>
        </div>
      </div>

    </div>
  </div>
</div>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
