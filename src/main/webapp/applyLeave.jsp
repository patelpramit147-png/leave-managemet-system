<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    if (session.getAttribute("employee") == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    String name = (String) session.getAttribute("employeeName");
    String initial = (name != null && !name.isEmpty()) ? String.valueOf(name.charAt(0)).toUpperCase() : "U";
    String todayStr = java.time.LocalDate.now().toString();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apply for Leave — LeaveDesk</title>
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
      <a href="${pageContext.request.contextPath}/applyLeave" class="nav-item active"><span class="nav-icon">📝</span> Apply for Leave</a>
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
    <div class="topbar"><span class="topbar-title">Apply for Leave</span></div>
    <div class="page-body">
      <div class="page-header">
        <h1>Submit Leave Request</h1>
        <p>Fill in the form below. Your manager will review and respond shortly.</p>
      </div>
      <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-error">⚠ ${error}</div>
      <% } %>
      <div class="form-card">
        <form action="${pageContext.request.contextPath}/applyLeave" method="post">
          <div class="form-row">
            <div class="form-group">
              <label for="fromDate">From Date</label>
              <input type="date" id="fromDate" name="fromDate" class="form-control"
                     min="<%= todayStr %>" value="${param.fromDate}" required onchange="updateMinTo()">
            </div>
            <div class="form-group">
              <label for="toDate">To Date</label>
              <input type="date" id="toDate" name="toDate" class="form-control"
                     min="<%= todayStr %>" value="${param.toDate}" required>
            </div>
          </div>
          <div id="dayPreview" class="day-preview" style="display:none">
            📅 <strong id="dayCount"></strong> day(s) of leave selected
          </div>
          <div class="form-group">
            <label for="reason">Reason for Leave</label>
            <textarea id="reason" name="reason" class="form-control"
                      placeholder="Briefly describe the reason for your leave request..." required>${param.reason}</textarea>
          </div>
          <div class="form-actions">
            <button type="submit" class="btn btn-primary">Submit Request</button>
            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-ghost">Cancel</a>
          </div>
        </form>
      </div>
      <div class="card mt-2" style="max-width:600px">
        <div class="card-header"><h2>💡 Tips</h2></div>
        <div class="card-body" style="font-size:.87rem;color:var(--gray-600);line-height:1.8">
          <ul style="padding-left:1.2rem">
            <li>Apply at least <strong class="text-red">2 working days</strong> in advance.</li>
            <li>Track your request under <em>My Leave History</em>.</li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</div>
<script>
function updateMinTo(){
  var f=document.getElementById('fromDate').value,t=document.getElementById('toDate');
  if(f){t.min=f;if(t.value&&t.value<f)t.value=f;}
  updateDayCount();
}
function updateDayCount(){
  var f=document.getElementById('fromDate').value,to=document.getElementById('toDate').value,p=document.getElementById('dayPreview');
  if(f&&to&&to>=f){document.getElementById('dayCount').textContent=Math.round((new Date(to)-new Date(f))/86400000)+1;p.style.display='block';}
  else p.style.display='none';
}
document.getElementById('fromDate').addEventListener('change',updateMinTo);
document.getElementById('toDate').addEventListener('change',updateDayCount);
</script>
</body>
</html>
