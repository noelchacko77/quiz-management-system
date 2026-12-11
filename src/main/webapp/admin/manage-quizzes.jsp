<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Quizzes</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .question-picker {
            max-height: 280px;
            overflow-y: auto;
            border: 1px solid var(--border);
            border-radius: 6px;
            padding: 12px;
        }
        .question-picker label {
            display: block;
            font-weight: 400;
            font-size: 0.88rem;
            padding: 6px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        .question-picker label:last-child { border-bottom: none; }
        .question-picker .cat-tag {
            display: inline-block;
            background: #e2f0fa;
            color: #1f6fa3;
            border-radius: 4px;
            padding: 1px 6px;
            font-size: 0.72rem;
            margin-right: 6px;
        }
    </style>
</head>
<body>

<div class="navbar">
    <div class="brand">📝 Admin Panel</div>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
</div>

<div class="container">

    <div class="card">
        <h2><c:if test="${not empty editQuiz}">Edit</c:if><c:if test="${empty editQuiz}">Create a New</c:if> Quiz</h2>

        <form action="${pageContext.request.contextPath}/admin/quizzes" method="post">
            <c:choose>
                <c:when test="${not empty editQuiz}">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="${editQuiz.id}">
                </c:when>
                <c:otherwise>
                    <input type="hidden" name="action" value="add">
                </c:otherwise>
            </c:choose>

            <div class="form-group">
                <label for="title">Quiz Title</label>
                <input type="text" id="title" name="title" value="${editQuiz.title}" required>
            </div>

            <div class="form-group">
                <label for="categoryId">Category</label>
                <select id="categoryId" name="categoryId" required>
                    <c:forEach var="cat" items="${categories}">
                        <option value="${cat.id}"
                            <c:if test="${not empty editQuiz and editQuiz.categoryId == cat.id}">selected</c:if>>
                            ${cat.name}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label for="durationMinutes">Duration (minutes)</label>
                <input type="number" id="durationMinutes" name="durationMinutes" min="1" max="180"
                       value="${empty editQuiz ? 5 : editQuiz.durationMinutes}" required>
            </div>

            <div class="form-group">
                <label for="description">Description</label>
                <textarea id="description" name="description" rows="2">${editQuiz.description}</textarea>
            </div>

            <div class="form-group">
                <label>Select Questions for this Quiz</label>
                <div class="question-picker">
                    <c:choose>
                        <c:when test="${empty allQuestions}">
                            <p style="color:#6b7280; margin:0;">No questions exist yet. Add some under "Manage Questions" first.</p>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="q" items="${allQuestions}">
                                <label>
                                    <input type="checkbox" name="questionIds" value="${q.id}"
                                        <c:if test="${selectedQuestionIds.contains(q.id)}">checked</c:if>>
                                    ${q.questionText}
                                </label>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <button type="submit" class="btn" style="margin-top:12px;">
                <c:if test="${not empty editQuiz}">Update</c:if><c:if test="${empty editQuiz}">Create</c:if> Quiz
            </button>
            <c:if test="${not empty editQuiz}">
                <a href="${pageContext.request.contextPath}/admin/quizzes" class="btn btn-secondary">Cancel</a>
            </c:if>
        </form>
    </div>

    <div class="card">
        <h2>All Quizzes</h2>
        <c:choose>
            <c:when test="${empty quizzes}">
                <p style="color:#6b7280;">No quizzes created yet.</p>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>Title</th>
                            <th>Category</th>
                            <th>Duration</th>
                            <th>Questions</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="quiz" items="${quizzes}">
                            <tr>
                                <td>${quiz.title}</td>
                                <td>${quiz.categoryName}</td>
                                <td>${quiz.durationMinutes} min</td>
                                <td>${quiz.questionCount}</td>
                                <td style="white-space:nowrap;">
                                    <a href="${pageContext.request.contextPath}/admin/quizzes?edit=${quiz.id}" class="btn" style="padding:6px 12px; font-size:0.85rem;">Edit</a>
                                    <form action="${pageContext.request.contextPath}/admin/quizzes" method="post" style="display:inline;"
                                          onsubmit="return confirm('Delete this quiz? Student results for it will also be removed.');">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="id" value="${quiz.id}">
                                        <button type="submit" class="btn btn-danger" style="padding:6px 12px; font-size:0.85rem;">Delete</button>
                                    </form>
                                </td>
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
