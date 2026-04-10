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
    <title>Dashboard — LeaveDesk</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="app-shell">
  <nav class="sidebar">
    <div class="sidebar-logo">🗓 Leave<span>Desk</span></div>
    <span class="sidebar-role-badge">Employee</span>
    <div class="sidebar-nav">
      <p class="nav-section-label">Menu</p>
      <a href="${pageContext.request.contextPath}/dashboard"  class="nav-item active"><span class="nav-icon">🏠</span> Dashboard</a>
      <a href="${pageContext.request.contextPath}/applyLeave" class="nav-item"><span class="nav-icon">📝</span> Apply for Leave</a>
      <a href="${pageContext.request.contextPath}/viewLeaves" class="nav-item"><span class="nav-icon">📋</span> My Leave History</a>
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
      <span class="topbar-title">Dashboard</span>
      <div class="topbar-actions">
        <a href="${pageContext.request.contextPath}/applyLeave" class="btn btn-primary btn-sm">+ Apply Leave</a>
      </div>
    </div>
    <div class="page-body">
      <div class="page-header">
        <h1>Welcome back, <%= name %> 👋</h1>
        <p>Here's a summary of your leave activity.</p>
      </div>
      <div class="stats-grid">
        <div class="stat-card"><div class="stat-icon purple">⏳</div><div><div class="stat-value">${pending}</div><div class="stat-label">Pending</div></div></div>
        <div class="stat-card"><div class="stat-icon green">✅</div><div><div class="stat-value">${approved}</div><div class="stat-label">Approved</div></div></div>
        <div class="stat-card"><div class="stat-icon red">❌</div><div><div class="stat-value">${rejected}</div><div class="stat-label">Rejected</div></div></div>
        <div class="stat-card"><div class="stat-icon blue">📊</div><div><div class="stat-value">${pending + approved + rejected}</div><div class="stat-label">Total Applied</div></div></div>
      </div>
      <div class="page-header" style="margin-bottom:.75rem"><h1 style="font-size:1rem">Quick Actions</h1></div>
      <div class="quick-actions">
        <a href="${pageContext.request.contextPath}/applyLeave" class="quick-action-card"><div class="qa-icon">📝</div><div class="qa-label">Apply for Leave</div><div class="qa-desc">Submit a new leave request</div></a>
        <a href="${pageContext.request.contextPath}/viewLeaves" class="quick-action-card"><div class="qa-icon">📋</div><div class="qa-label">View History</div><div class="qa-desc">Check all your leave requests</div></a>
      </div>
      <div class="card">
        <div class="card-header"><h2>ℹ️ Leave Policy Reminder</h2></div>
        <div class="card-body" style="font-size:.88rem;color:var(--gray-600);line-height:1.85">
          <ul style="padding-left:1.2rem">
            <li>Apply at least <strong class="text-red">2 working days</strong> in advance.</li>
            <li>Leave requests reviewed within <strong class="text-red">1 business day</strong>.</li>
            <li>Approved leaves cannot be cancelled once the date has passed.</li>
            <li>Contact HR for emergency or medical leave considerations.</li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</div>
</body>
</html>
