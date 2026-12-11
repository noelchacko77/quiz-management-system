<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Online Quiz Application</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="navbar">
    <div class="brand">📝 Online Quiz Application</div>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/register.jsp">Register</a>
    </div>
</div>

<div class="container" style="max-width:420px;">
    <div class="card">
        <h2>Log in</h2>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>
        <c:if test="${not empty message}">
            <div class="alert alert-success">${message}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>
            <button type="submit" class="btn" style="width:100%;">Login</button>
        </form>

        <p style="margin-top:16px; font-size:0.9rem;">
            New here? <a href="${pageContext.request.contextPath}/register.jsp">Create an account</a>
        </p>
        <p style="margin-top:8px; font-size:0.8rem; color:#6b7280;">
            Admin demo login: admin@quiz.com / admin123
        </p>
    </div>
</div>

</body>
</html>
