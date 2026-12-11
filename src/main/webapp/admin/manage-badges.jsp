<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Badges</title>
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
        <h2><c:if test="${not empty editBadge}">Edit</c:if><c:if test="${empty editBadge}">Create a New</c:if> Badge</h2>

        <form action="${pageContext.request.contextPath}/admin/badges" method="post">
            <c:choose>
                <c:when test="${not empty editBadge}">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="${editBadge.id}">
                </c:when>
                <c:otherwise>
                    <input type="hidden" name="action" value="add">
                </c:otherwise>
            </c:choose>

            <div class="form-group">
                <label for="name">Badge Name</label>
                <input type="text" id="name" name="name" value="${editBadge.name}" required>
            </div>

            <div class="form-group">
                <label for="icon">Icon (emoji)</label>
                <input type="text" id="icon" name="icon" value="${editBadge.icon}" placeholder="🏅" maxlength="10">
            </div>

            <div class="form-group">
                <label for="description">Description</label>
                <input type="text" id="description" name="description" value="${editBadge.description}">
            </div>

            <div class="form-group">
                <label for="minPercentage">Minimum Score Percentage to Unlock</label>
                <input type="number" id="minPercentage" name="minPercentage" min="0" max="100"
                       value="${empty editBadge ? 50 : editBadge.minPercentage}" required>
            </div>

            <button type="submit" class="btn">
                <c:if test="${not empty editBadge}">Update</c:if><c:if test="${empty editBadge}">Create</c:if> Badge
            </button>
            <c:if test="${not empty editBadge}">
                <a href="${pageContext.request.contextPath}/admin/badges" class="btn btn-secondary">Cancel</a>
            </c:if>
        </form>
    </div>

    <div class="card">
        <h2>All Badges</h2>
        <c:choose>
            <c:when test="${empty badges}">
                <p style="color:#6b7280;">No badges defined yet.</p>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th></th>
                            <th>Name</th>
                            <th>Description</th>
                            <th>Unlocks at</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="b" items="${badges}">
                            <tr>
                                <td style="font-size:1.4rem;">${b.icon}</td>
                                <td>${b.name}</td>
                                <td>${b.description}</td>
                                <td>${b.minPercentage}%+</td>
                                <td style="white-space:nowrap;">
                                    <a href="${pageContext.request.contextPath}/admin/badges?edit=${b.id}" class="btn" style="padding:6px 12px; font-size:0.85rem;">Edit</a>
                                    <form action="${pageContext.request.contextPath}/admin/badges" method="post" style="display:inline;"
                                          onsubmit="return confirm('Delete this badge?');">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="id" value="${b.id}">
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
