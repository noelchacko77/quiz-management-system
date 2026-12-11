<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - Online Quiz Application</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="navbar">
    <div class="brand">📝 Online Quiz Application</div>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/login.jsp">Login</a>
    </div>
</div>

<div class="container" style="max-width:480px;">
    <div class="card">
        <h2>Create your account</h2>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>
        <div id="clientError" class="alert alert-error" style="display:none;"></div>

        <form action="${pageContext.request.contextPath}/register" method="post"
              onsubmit="return validateRegisterForm();">

            <div class="form-group">
                <label for="name">Full Name</label>
                <input type="text" id="name" name="name" required>
            </div>

            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required minlength="6">
            </div>

            <div class="form-group">
                <label for="confirmPassword">Confirm Password</label>
                <input type="password" id="confirmPassword" name="confirmPassword" required minlength="6">
            </div>

            <button type="submit" class="btn" style="width:100%;">Register</button>
        </form>

        <p style="margin-top:16px; font-size:0.9rem;">
            Already have an account? <a href="${pageContext.request.contextPath}/login.jsp">Log in</a>
        </p>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/validate.js"></script>
</body>
</html>
