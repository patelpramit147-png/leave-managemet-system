<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login — LeaveDesk</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-bg">
    <div class="auth-brand">
        <div class="brand-logo">🗓 LeaveDesk</div>
        <p class="brand-tagline">A smart, simple leave management platform for modern teams.</p>
        <div class="brand-features">
            <div class="brand-feature"><span class="icon">📋</span> Apply for leave in seconds</div>
            <div class="brand-feature"><span class="icon">✅</span> Real-time approval tracking</div>
            <div class="brand-feature"><span class="icon">📊</span> Full leave history at a glance</div>
            <div class="brand-feature"><span class="icon">🔔</span> Admin panel for quick decisions</div>
        </div>
    </div>
    <div class="auth-panel">
        <div class="auth-card">
            <h1>Welcome back</h1>
            <p class="subtitle">Sign in to your account to continue</p>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">⚠ ${error}</div>
            <% } %>
            <% if (request.getParameter("logout") != null) { %>
                <div class="alert alert-success">✓ You have been signed out successfully.</div>
            <% } %>
            <% if (request.getAttribute("success") != null) { %>
                <div class="alert alert-success">✓ ${success}</div>
            <% } %>

            <form action="${pageContext.request.contextPath}/login" method="post">
                <div class="form-group">
                    <label for="email">Email address</label>
                    <input type="email" id="email" name="email" class="form-control"
                           placeholder="you@company.com" value="${param.email}" required autofocus>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" class="form-control"
                           placeholder="••••••••" required>
                </div>
                <button type="submit" class="btn-auth">Sign In →</button>
            </form>

            <p class="auth-footer">
                Don't have an account? <a href="${pageContext.request.contextPath}/register">Create one</a>
            </p>
            <div class="demo-box">
                <strong>Admin:</strong> admin@company.com / admin123<br>
                <strong>Employee:</strong> john@company.com / emp123
            </div>
        </div>
    </div>
</div>
</body>
</html>
