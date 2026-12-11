<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${category.name} Quizzes</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="navbar">
    <div class="brand">📝 Online Quiz Application</div>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/student/categories">Back to Categories</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
</div>

<div class="container">
    <div class="card">
        <h2>${category.name} Quizzes</h2>

        <c:choose>
            <c:when test="${empty quizzes}">
                <p style="color:#6b7280;">No quizzes are available in this category yet.</p>
            </c:when>
            <c:otherwise>
                <div class="category-grid">
                    <c:forEach var="quiz" items="${quizzes}">
                        <a class="category-tile" href="${pageContext.request.contextPath}/student/quiz?quizId=${quiz.id}">
                            <h3>${quiz.title}</h3>
                            <p style="color:#6b7280; margin:6px 0 0; font-size:0.85rem;">${quiz.description}</p>
                            <p style="color:#9ca3af; margin:10px 0 0; font-size:0.8rem;">
                                ${quiz.questionCount} questions · ${quiz.durationMinutes} min
                            </p>
                        </a>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

</body>
</html>
