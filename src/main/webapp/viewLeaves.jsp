<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("employee") == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    String name = (String) session.getAttribute("employeeName");
    String initial = (name != null && !name.isEmpty()) ? String.valueOf(name.charAt(0)).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Leave History — LeaveDesk</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="app-shell">
  <nav class="sidebar">
    <div class="sidebar-logo">🗓 Leave<span>Desk</span></div>
    <span class="sidebar-role-badge">Employee</span>
    <div class="sidebar-nav">
      <p class="nav-section-label">Menu</p>
      <a href="${pageContext.request.contextPath}/dashboard"  class="nav-item"><span class="nav-icon">🏠</span> Dashboard</a>
      <a href="${pageContext.request.contextPath}/applyLeave" class="nav-item"><span class="nav-icon">📝</span> Apply for Leave</a>
      <a href="${pageContext.request.contextPath}/viewLeaves" class="nav-item active"><span class="nav-icon">📋</span> My Leave History</a>
    </div>
    <div class="sidebar-footer">
      <div class="user-info">
        <div class="user-avatar"><%= initial %></div>
        <div><div class="user-name"><%= name %></div><div class="user-email">Employee</div></div>
      </div>
      <a href="${pageContext.request.contextPath}/logout"><button class="btn-logout">Sign Out</button></a>
    </div>
  </nav>
  <div class="main-content">
    <div class="topbar">
      <span class="topbar-title">My Leave History</span>
      <div class="topbar-actions">
        <a href="${pageContext.request.contextPath}/applyLeave" class="btn btn-primary btn-sm">+ Apply Leave</a>
      </div>
    </div>
    <div class="page-body">
      <div class="page-header">
        <h1>Leave History</h1>
        <p>All your submitted leave requests and their current status.</p>
      </div>
      <% if (request.getAttribute("success") != null) { %>
        <div class="alert alert-success">✓ ${success}</div>
      <% } %>
      <div class="stats-grid" style="grid-template-columns:repeat(3,1fr)">
        <div class="stat-card"><div class="stat-icon purple">⏳</div><div><div class="stat-value">${pending}</div><div class="stat-label">Pending</div></div></div>
        <div class="stat-card"><div class="stat-icon green">✅</div><div><div class="stat-value">${approved}</div><div class="stat-label">Approved</div></div></div>
        <div class="stat-card"><div class="stat-icon red">❌</div><div><div class="stat-value">${rejected}</div><div class="stat-label">Rejected</div></div></div>
      </div>
      <div class="card">
        <div class="card-header"><h2>All Requests (${leaves.size()})</h2></div>
        <div class="table-wrap">
          <c:choose>
            <c:when test="${empty leaves}">
              <div class="empty-state"><div class="empty-icon">📭</div><p>No leave requests yet. <a href="${pageContext.request.contextPath}/applyLeave" style="color:var(--red-2)">Apply for leave</a></p></div>
            </c:when>
            <c:otherwise>
              <table>
                <thead><tr><th>#</th><th>From</th><th>To</th><th>Days</th><th>Reason</th><th>Applied On</th><th>Status</th></tr></thead>
                <tbody>
                  <c:forEach var="leave" items="${leaves}" varStatus="loop">
                    <tr>
                      <td class="text-muted text-sm">${loop.count}</td>
                      <td><strong>${leave.fromDate}</strong></td>
                      <td><strong>${leave.toDate}</strong></td>
                      <td><span class="days-pill">${leave.days}d</span></td>
                      <td style="max-width:220px;word-break:break-word">${leave.reason}</td>
                      <td class="text-muted text-sm">${leave.appliedOn}</td>
                      <td>
                        <c:choose>
                          <c:when test="${leave.status == 'PENDING'}"><span class="badge badge-pending">Pending</span></c:when>
                          <c:when test="${leave.status == 'APPROVED'}"><span class="badge badge-approved">Approved</span></c:when>
                          <c:otherwise><span class="badge badge-rejected">Rejected</span></c:otherwise>
                        </c:choose>
                      </td>
                    </tr>
                  </c:forEach>
                </tbody>
              </table>
            </c:otherwise>
          </c:choose>
        </div>
      </div>
    </div>
  </div>
</div>
</body>
</html>
