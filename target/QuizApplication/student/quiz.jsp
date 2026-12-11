<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${quiz.title}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="navbar">
    <div class="brand">📝 ${quiz.title}</div>
    <div class="nav-links">
        <span id="timer" data-seconds="${timeLimitSeconds}">Time left: --:--</span>
    </div>
</div>

<div class="container">
    <div class="card">
        <p style="color:#6b7280; margin-top:0;">
            Answer all ${fn:length(questions)} questions below. The quiz auto-submits when the timer runs out.
        </p>

        <form id="quizForm" action="${pageContext.request.contextPath}/student/submit" method="post">
            <c:forEach var="q" items="${questions}" varStatus="loop">
                <div class="question-block">
                    <p class="q-text">${loop.index + 1}. ${q.questionText}</p>

                    <div class="option-row">
                        <input type="radio" id="q${q.id}_a" name="q_${q.id}" value="A">
                        <label for="q${q.id}_a">${q.optionA}</label>
                    </div>
                    <div class="option-row">
                        <input type="radio" id="q${q.id}_b" name="q_${q.id}" value="B">
                        <label for="q${q.id}_b">${q.optionB}</label>
                    </div>
                    <div class="option-row">
                        <input type="radio" id="q${q.id}_c" name="q_${q.id}" value="C">
                        <label for="q${q.id}_c">${q.optionC}</label>
                    </div>
                    <div class="option-row">
                        <input type="radio" id="q${q.id}_d" name="q_${q.id}" value="D">
                        <label for="q${q.id}_d">${q.optionD}</label>
                    </div>
                </div>
            </c:forEach>

            <button type="submit" class="btn btn-accent" style="margin-top:16px;">Submit Quiz</button>
        </form>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/timer.js"></script>
</body>
</html>
