<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your Result</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="navbar">
    <div class="brand">📝 Quiz Result</div>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/student/categories">Back to Categories</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
</div>

<div class="container">
    <div class="card score-banner">
        <p style="color:#6b7280; margin:0;">${quiz.title}</p>
        <div class="score-value">${score} / ${total}</div>
        <p style="color:#6b7280;">
            <c:set var="pct" value="${(score * 100) / total}"/>
            You scored ${pct}%
        </p>
    </div>

    <c:if test="${not empty newlyEarnedBadges}">
        <div class="card" style="background:#fffbea; border-color:#f5d76e;">
            <h2 style="margin-top:0;">🎉 New Badge<c:if test="${fn:length(newlyEarnedBadges) > 1}">s</c:if> Unlocked!</h2>
            <div class="category-grid">
                <c:forEach var="b" items="${newlyEarnedBadges}">
                    <div class="category-tile" style="cursor:default;">
                        <div style="font-size:2rem;">${b.icon}</div>
                        <h3 style="margin:6px 0 0;">${b.name}</h3>
                        <p style="color:#6b7280; margin:6px 0 0; font-size:0.85rem;">${b.description}</p>
                    </div>
                </c:forEach>
            </div>
        </div>
    </c:if>

    <div class="card">
        <h2>Answer Review</h2>
        <c:forEach var="row" items="${review}" varStatus="loop">
            <div class="question-block">
                <p class="q-text">${loop.index + 1}. ${row[0]}</p>
                <c:choose>
                    <c:when test="${row[3] == 'true'}">
                        <p class="review-row correct">✔ Your answer: ${row[1]} — Correct</p>
                    </c:when>
                    <c:otherwise>
                        <p class="review-row incorrect">
                            ✘ Your answer: ${row[1]} — Correct answer: ${row[2]}
                        </p>
                    </c:otherwise>
                </c:choose>
            </div>
        </c:forEach>
    </div>
</div>

</body>
</html>
