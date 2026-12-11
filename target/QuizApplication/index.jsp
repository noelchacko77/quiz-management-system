<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Online Quiz Application</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="navbar">
    <div class="brand">📝 Online Quiz Application</div>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/login.jsp">Login</a>
        <a href="${pageContext.request.contextPath}/register.jsp">Register</a>
    </div>
</div>

<div class="container">
    <div class="card" style="text-align:center;">
        <h2>Welcome!</h2>
        <p>Test your knowledge across Java, Databases, and Aptitude — timed, scored instantly.</p>
        <a href="${pageContext.request.contextPath}/register.jsp" class="btn">Get Started</a>
        <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-secondary">I already have an account</a>
    </div>
</div>

</body>
</html>
