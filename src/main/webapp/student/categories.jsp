<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Choose a Category - Online Quiz Application</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="navbar">
    <div class="brand">📝 Online Quiz Application</div>
    <div class="nav-links">
        <span>Hi, ${sessionScope.user.name} <span class="badge badge-student">Student</span></span>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
</div>

<div class="container">

    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>

    <div class="card">
        <h2>Choose a Quiz Category</h2>
        <div class="category-grid">
            <c:forEach var="cat" items="${categories}">
                <a class="category-tile" href="${pageContext.request.contextPath}/student/quizzes?categoryId=${cat.id}">
                    <h3>${cat.name}</h3>
                    <p style="color:#6b7280; margin:6px 0 0;">View quizzes →</p>
                </a>
            </c:forEach>
        </div>
    </div>

    <div class="card">
        <h2>Your Badges</h2>
        <c:choose>
            <c:when test="${empty myBadges}">
                <p style="color:#6b7280;">No badges earned yet — score well on a quiz to unlock your first one!</p>
            </c:when>
            <c:otherwise>
                <div class="category-grid">
                    <c:forEach var="b" items="${myBadges}">
                        <div class="category-tile" style="cursor:default;">
                            <div style="font-size:2rem;">${b.badgeIcon}</div>
                            <h3 style="margin:6px 0 0;">${b.badgeName}</h3>
                            <p style="color:#6b7280; margin:6px 0 0; font-size:0.85rem;">${b.badgeDescription}</p>
                            <p style="color:#9ca3af; margin:6px 0 0; font-size:0.78rem;">from ${b.quizTitle}</p>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <div class="card">
        <h2>Your Past Attempts</h2>
        <c:choose>
            <c:when test="${empty pastResults}">
                <p style="color:#6b7280;">You haven't attempted any quiz yet.</p>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>Quiz</th>
                            <th>Category</th>
                            <th>Score</th>
                            <th>Percentage</th>
                            <th>Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="r" items="${pastResults}">
                            <tr>
                                <td>${r.quizTitle}</td>
                                <td>${r.categoryName}</td>
                                <td>${r.score} / ${r.totalQuestions}</td>
                                <td>${r.percentage}%</td>
                                <td><fmt:formatDate value="${r.attemptedOn}" pattern="dd MMM yyyy, hh:mm a"/></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>

</div>

</body>
</html>
