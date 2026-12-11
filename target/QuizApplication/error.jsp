<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Something Went Wrong</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container" style="max-width:480px; margin-top:80px;">
    <div class="card" style="text-align:center;">
        <h2>Oops, something went wrong.</h2>
        <p style="color:#6b7280;">The page you're looking for doesn't exist or an error occurred.</p>
        <a href="${pageContext.request.contextPath}/index.jsp" class="btn">Go Home</a>
    </div>
</div>
</body>
</html>
