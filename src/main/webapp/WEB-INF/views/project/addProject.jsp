<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<div class="card">
    <h2 class="card-title">Add Project</h2>
    <form action="${pageContext.request.contextPath}/project/saveProject" method="post" class="form-container">

        <div class="form-group">
            <label class="form-label" for="projectId">Project ID</label>
            <input type="text" id="projectId" name="projectId" class="form-input" value="${projectId}" readonly />
        </div>

        <div class="form-group">
            <label class="form-label" for="projectDescription">Project Description</label>
            <input type="text" id="projectDescription" name="description" class="form-input" required />
        </div>

        <div class="form-group">
            <label class="form-label" for="startDate">Start Date</label>
            <input type="date" id="startDate" name="startDate" class="form-input" required />
        </div>

        <div class="form-group">
            <label class="form-label" for="endDate">End Date</label>
            <input type="date" id="endDate" name="endDate" class="form-input" required />
        </div>

        <div class="form-group">
            <label class="form-label" for="clientId">Client</label>
            <select id="clientId" name="client.clientId" class="form-input" required>
                <option value="">-- Select Client --</option>
                <c:forEach var="client" items="${clients}">
                    <option value="${client.clientId}">${client.clientName}</option>
                </c:forEach>
            </select>
        </div>

        <div class="form-actions">
            <button type="submit" class="action-button">Add Project</button>
        </div>
    </form>
</div>
