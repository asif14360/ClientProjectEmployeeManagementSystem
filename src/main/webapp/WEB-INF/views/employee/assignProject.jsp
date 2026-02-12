<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<div class="card">
    <h2>Assign Project to Employee</h2>

    <c:if test="${not empty errorMsg}">
        <script>
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: '${errorMsg}'
            });
        </script>
    </c:if>

    <c:if test="${not empty successMsg}">
        <script>
            Swal.fire({
                icon: 'success',
                title: 'Success',
                text: '${successMsg}'
            });
        </script>
    </c:if>

    <form id="assignForm" action="assignProject" method="post" class="form-container">

        <!-- Employee Selection -->
        <div class="form-group">
            <label class="form-label">Select Employee</label>
            <select id="employeeId" name="employeeId" class="form-input" required>
                <option value="">-- Select Employee --</option>
                <c:forEach var="emp" items="${list}">
                    <option value="${emp.employeeId}">
                        ${emp.employeeId} - ${emp.employeeName}
                    </option>
                </c:forEach>
            </select>
        </div>

        <!-- Project Name -->
        <div class="form-group">
            <label class="form-label">Project Name</label>
			<select id="projectId" name="projectId" class="form-input" required>
			                <option value="">-- Select Project --</option>
			                <c:forEach var="project" items="${projects}">
			                    <option value="${project.projectId}">
			                        ${project .projectId} - ${project.description}
			                    </option>
			                </c:forEach>
			            </select>

        <!-- Buttons -->
        <button type="submit" class="btn btn-primary">Assign Project</button>
        <button type="reset" class="btn btn-secondary">Reset</button>
    </form>
</div>
