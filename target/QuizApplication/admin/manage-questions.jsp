<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Questions</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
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
        <h2><c:if test="${not empty editQuestion}">Edit</c:if><c:if test="${empty editQuestion}">Add a New</c:if> Question</h2>

        <form action="${pageContext.request.contextPath}/admin/questions" method="post">
            <c:choose>
                <c:when test="${not empty editQuestion}">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="${editQuestion.id}">
                </c:when>
                <c:otherwise>
                    <input type="hidden" name="action" value="add">
                </c:otherwise>
            </c:choose>

            <div class="form-group">
                <label for="categoryId">Category</label>
                <select id="categoryId" name="categoryId" required>
                    <c:forEach var="cat" items="${categories}">
                        <option value="${cat.id}"
                            <c:if test="${not empty editQuestion and editQuestion.categoryId == cat.id}">selected</c:if>>
                            ${cat.name}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label for="questionText">Question</label>
                <textarea id="questionText" name="questionText" rows="2" required>${editQuestion.questionText}</textarea>
            </div>

            <div class="form-group">
                <label for="optionA">Option A</label>
                <input type="text" id="optionA" name="optionA" value="${editQuestion.optionA}" required>
            </div>
            <div class="form-group">
                <label for="optionB">Option B</label>
                <input type="text" id="optionB" name="optionB" value="${editQuestion.optionB}" required>
            </div>
            <div class="form-group">
                <label for="optionC">Option C</label>
                <input type="text" id="optionC" name="optionC" value="${editQuestion.optionC}" required>
            </div>
            <div class="form-group">
                <label for="optionD">Option D</label>
                <input type="text" id="optionD" name="optionD" value="${editQuestion.optionD}" required>
            </div>

            <div class="form-group">
                <label for="correctOption">Correct Option</label>
                <select id="correctOption" name="correctOption" required>
                    <option value="A" <c:if test="${editQuestion.correctOption == 'A'}">selected</c:if>>A</option>
                    <option value="B" <c:if test="${editQuestion.correctOption == 'B'}">selected</c:if>>B</option>
                    <option value="C" <c:if test="${editQuestion.correctOption == 'C'}">selected</c:if>>C</option>
                    <option value="D" <c:if test="${editQuestion.correctOption == 'D'}">selected</c:if>>D</option>
                </select>
            </div>

            <button type="submit" class="btn">
                <c:if test="${not empty editQuestion}">Update</c:if><c:if test="${empty editQuestion}">Add</c:if> Question
            </button>
            <c:if test="${not empty editQuestion}">
                <a href="${pageContext.request.contextPath}/admin/questions" class="btn btn-secondary">Cancel</a>
            </c:if>
        </form>
    </div>

    <div class="card">
        <h2>All Questions</h2>
        <table>
            <thead>
                <tr>
                    <th>Question</th>
                    <th>Correct</th>
                    <th></th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="q" items="${questions}">
                    <tr>
                        <td>${q.questionText}</td>
                        <td>${q.correctOption}</td>
                        <td style="white-space:nowrap;">
                            <a href="${pageContext.request.contextPath}/admin/questions?edit=${q.id}" class="btn" style="padding:6px 12px; font-size:0.85rem;">Edit</a>
                            <form action="${pageContext.request.contextPath}/admin/questions" method="post" style="display:inline;"
                                  onsubmit="return confirm('Delete this question?');">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="${q.id}">
                                <button type="submit" class="btn btn-danger" style="padding:6px 12px; font-size:0.85rem;">Delete</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

</div>

</body>
</html>
