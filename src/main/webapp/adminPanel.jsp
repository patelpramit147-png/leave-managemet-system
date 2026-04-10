<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("employee") == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    if (!"ADMIN".equals(session.getAttribute("role"))) { response.sendRedirect(request.getContextPath() + "/dashboard"); return; }
    String name = (String) session.getAttribute("employeeName");
    String initial = (name != null && !name.isEmpty()) ? String.valueOf(name.charAt(0)).toUpperCase() : "A";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel — LeaveDesk</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="app-shell">
  <nav class="sidebar">
    <div class="sidebar-logo">🗓 Leave<span>Desk</span></div>
    <span class="sidebar-role-badge admin">Admin</span>
    <div class="sidebar-nav">
      <p class="nav-section-label">Admin Menu</p>
      <a href="${pageContext.request.contextPath}/adminPanel" class="nav-item active"><span class="nav-icon">🛡</span> Admin Panel</a>
    </div>
    <div class="sidebar-footer">
      <div class="user-info">
        <div class="user-avatar"><%= initial %></div>
        <div><div class="user-name"><%= name %></div><div class="user-email">Administrator</div></div>
      </div>
      <a href="${pageContext.request.contextPath}/logout"><button class="btn-logout">Sign Out</button></a>
    </div>
  </nav>
  <div class="main-content">
    <div class="topbar">
      <span class="topbar-title">Admin Panel</span>
      <span class="text-sm text-red fw-600">● ${pendingCount} pending review</span>
    </div>
    <div class="page-body">
      <div class="page-header">
        <h1>Leave Management — Admin</h1>
        <p>Review, approve, or reject employee leave requests.</p>
      </div>
      <% if (request.getAttribute("success") != null) { %><div class="alert alert-success">✓ ${success}</div><% } %>
      <% if (request.getAttribute("error")   != null) { %><div class="alert alert-error">⚠ ${error}</div><% } %>

      <div class="stats-grid" style="grid-template-columns:1fr 1fr">
        <div class="stat-card"><div class="stat-icon blue">📊</div><div><div class="stat-value">${totalCount}</div><div class="stat-label">Total Requests</div></div></div>
        <div class="stat-card" style="border-left:4px solid var(--red-2)"><div class="stat-icon red">⏳</div><div><div class="stat-value text-red">${pendingCount}</div><div class="stat-label">Pending</div></div></div>
      </div>

      <div class="tab-bar">
        <button class="tab-btn active" onclick="switchTab('pending',this)">⏳ Pending Review (${pendingCount})</button>
        <button class="tab-btn" onclick="switchTab('all',this)">📋 All Requests (${totalCount})</button>
      </div>

      <!-- Pending -->
      <div id="tab-pending" class="tab-panel active">
        <div class="card card-pending-accent">
          <div class="card-header"><h2>Pending Leave Requests</h2></div>
          <div class="table-wrap">
            <c:choose>
              <c:when test="${empty pendingLeaves}">
                <div class="empty-state"><div class="empty-icon">🎉</div><p>All caught up! No pending leave requests.</p></div>
              </c:when>
              <c:otherwise>
                <table>
                  <thead><tr><th>Employee</th><th>From</th><th>To</th><th>Days</th><th>Reason</th><th>Applied On</th><th>Actions</th></tr></thead>
                  <tbody>
                    <c:forEach var="leave" items="${pendingLeaves}">
                      <tr class="pending-row">
                        <td>
                          <div class="emp-cell">
                            <div class="mini-avatar">${leave.employee.name.substring(0,1).toUpperCase()}</div>
                            <div><div class="fw-600">${leave.employee.name}</div><div class="text-muted text-sm">${leave.employee.email}</div></div>
                          </div>
                        </td>
                        <td><strong>${leave.fromDate}</strong></td>
                        <td><strong>${leave.toDate}</strong></td>
                        <td><span class="days-pill">${leave.days}d</span></td>
                        <td style="max-width:200px;word-break:break-word;font-size:.85rem">${leave.reason}</td>
                        <td class="text-muted text-sm">${leave.appliedOn}</td>
                        <td>
                          <div class="action-btns">
                            <form action="${pageContext.request.contextPath}/approveLeave" method="post" style="display:inline">
                              <input type="hidden" name="leaveId" value="${leave.leaveId}">
                              <button type="submit" class="btn btn-success btn-sm" onclick="return confirm('Approve this leave request?')">✓ Approve</button>
                            </form>
                            <form action="${pageContext.request.contextPath}/rejectLeave" method="post" style="display:inline">
                              <input type="hidden" name="leaveId" value="${leave.leaveId}">
                              <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Reject this leave request?')">✗ Reject</button>
                            </form>
                          </div>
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

      <!-- All -->
      <div id="tab-all" class="tab-panel">
        <div class="card">
          <div class="card-header"><h2>All Leave Requests</h2></div>
          <div class="table-wrap">
            <c:choose>
              <c:when test="${empty allLeaves}">
                <div class="empty-state"><div class="empty-icon">📭</div><p>No leave requests have been submitted yet.</p></div>
              </c:when>
              <c:otherwise>
                <table>
                  <thead><tr><th>#</th><th>Employee</th><th>From</th><th>To</th><th>Days</th><th>Reason</th><th>Applied On</th><th>Status</th><th>Actions</th></tr></thead>
                  <tbody>
                    <c:forEach var="leave" items="${allLeaves}" varStatus="loop">
                      <tr>
                        <td class="text-muted text-sm">${loop.count}</td>
                        <td>
                          <div class="emp-cell">
                            <div class="mini-avatar">${leave.employee.name.substring(0,1).toUpperCase()}</div>
                            <div class="fw-600 text-sm">${leave.employee.name}</div>
                          </div>
                        </td>
                        <td>${leave.fromDate}</td>
                        <td>${leave.toDate}</td>
                        <td><span class="days-pill">${leave.days}d</span></td>
                        <td style="max-width:160px;word-break:break-word;font-size:.82rem">${leave.reason}</td>
                        <td class="text-muted text-sm">${leave.appliedOn}</td>
                        <td>
                          <c:choose>
                            <c:when test="${leave.status == 'PENDING'}"><span class="badge badge-pending">Pending</span></c:when>
                            <c:when test="${leave.status == 'APPROVED'}"><span class="badge badge-approved">Approved</span></c:when>
                            <c:otherwise><span class="badge badge-rejected">Rejected</span></c:otherwise>
                          </c:choose>
                        </td>
                        <td>
                          <c:if test="${leave.status == 'PENDING'}">
                            <div class="action-btns">
                              <form action="${pageContext.request.contextPath}/approveLeave" method="post" style="display:inline">
                                <input type="hidden" name="leaveId" value="${leave.leaveId}">
                                <button type="submit" class="btn btn-success btn-sm" onclick="return confirm('Approve?')">✓</button>
                              </form>
                              <form action="${pageContext.request.contextPath}/rejectLeave" method="post" style="display:inline">
                                <input type="hidden" name="leaveId" value="${leave.leaveId}">
                                <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Reject?')">✗</button>
                              </form>
                            </div>
                          </c:if>
                          <c:if test="${leave.status != 'PENDING'}"><span class="text-muted">—</span></c:if>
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
</div>
<script>
function switchTab(tab,btn){
  document.querySelectorAll('.tab-panel').forEach(p=>p.classList.remove('active'));
  document.querySelectorAll('.tab-btn').forEach(b=>b.classList.remove('active'));
  document.getElementById('tab-'+tab).classList.add('active');
  btn.classList.add('active');
}
</script>
</body>
</html>
