<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Error — LeaveDesk</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="error-screen">
    <div style="font-size:3.5rem">⚠️</div>
    <h1>Something went wrong</h1>
    <p><%
        Integer code = (Integer) request.getAttribute("jakarta.servlet.error.status_code");
        out.print(code != null && code == 404 ? "The page you're looking for doesn't exist." : "An unexpected error occurred. Please try again.");
    %></p>
    <a href="${pageContext.request.contextPath}/login"
       style="padding:.7rem 1.5rem;background:linear-gradient(135deg,#7c3aed,#dc2626);color:#fff;border-radius:8px;font-weight:700;text-decoration:none">
        ← Back to Login
    </a>
</div>
</body>
</html>
