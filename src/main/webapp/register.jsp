<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register — LeaveDesk</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="auth-bg">
    <div class="auth-brand">
        <div class="brand-logo">🗓 LeaveDesk</div>
        <p class="brand-tagline">Join your team on LeaveDesk — manage leave requests effortlessly.</p>
        <div class="brand-features">
            <div class="brand-feature"><span class="icon">⚡</span> Quick one-minute setup</div>
            <div class="brand-feature"><span class="icon">🔒</span> Secure and private</div>
            <div class="brand-feature"><span class="icon">📱</span> Works on any device</div>
        </div>
    </div>
    <div class="auth-panel">
        <div class="auth-card">
            <h1>Create account</h1>
            <p class="subtitle">Fill in your details below to get started</p>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">⚠ ${error}</div>
            <% } %>

            <form action="${pageContext.request.contextPath}/register" method="post">
                <div class="form-group">
                    <label for="name">Full name</label>
                    <input type="text" id="name" name="name" class="form-control"
                           placeholder="John Doe" value="${param.name}" required autofocus>
                </div>
                <div class="form-group">
                    <label for="email">Work email</label>
                    <input type="email" id="email" name="email" class="form-control"
                           placeholder="you@company.com" value="${param.email}" required>
                </div>
                <div class="form-group">
                    <label for="password">Password <span style="color:var(--gray-400);font-weight:400">(min. 6 chars)</span></label>
                    <input type="password" id="password" name="password" class="form-control"
                           placeholder="••••••••" required minlength="6">
                </div>
                <div class="form-group">
                    <label for="confirmPassword">Confirm password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" class="form-control"
                           placeholder="••••••••" required>
                </div>
                <button type="submit" class="btn-auth">Create Account →</button>
            </form>

            <p class="auth-footer">
                Already have an account? <a href="${pageContext.request.contextPath}/login">Sign in</a>
            </p>
        </div>
    </div>
</div>
</body>
</html>
