<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="navbar">
    <div class="brand">📝 Admin Panel</div>
    <div class="nav-links">
        <span>Hi, ${sessionScope.user.name} <span class="badge badge-admin">Admin</span></span>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
</div>

<div class="container">

    <div class="stats-grid">
        <div class="stat-card">
            <div class="num">${categoryCount}</div>
            <div class="label">Categories</div>
        </div>
        <div class="stat-card">
            <div class="num">${questionCount}</div>
            <div class="label">Questions</div>
        </div>
        <div class="stat-card">
            <div class="num">${quizCount}</div>
            <div class="label">Quizzes</div>
        </div>
        <div class="stat-card">
            <div class="num">${badgeCount}</div>
            <div class="label">Badges</div>
        </div>
        <div class="stat-card">
            <div class="num">${attemptCount}</div>
            <div class="label">Quiz Attempts</div>
        </div>
    </div>

    <div class="card">
        <h2>Manage Content</h2>
        <p style="color:#6b7280;">Add, edit, or remove quiz questions, build quizzes from them, define badges, and review how students have performed.</p>
        <a href="${pageContext.request.contextPath}/admin/questions" class="btn">Manage Questions</a>
        <a href="${pageContext.request.contextPath}/admin/quizzes" class="btn">Manage Quizzes</a>
        <a href="${pageContext.request.contextPath}/admin/badges" class="btn">Manage Badges</a>
        <a href="${pageContext.request.contextPath}/admin/results" class="btn btn-secondary">View Student Results</a>
    </div>

</div>

</body>
</html>
