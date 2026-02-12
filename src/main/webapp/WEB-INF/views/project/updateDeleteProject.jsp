<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<form action="updateDeleteProject" method="post" class="form-container">
    <h2 class="card-title">Update / Delete Project</h2>
    <div class="form-group">
        <label class="form-label">Select Project ID</label>
        <input list="projectIds" id="projectId" name="projectId" class="form-input"
               value="${project.projectId}" required
               onchange="this.form.submit();" />
			   <c:if test="${not empty errorMsg}">
			   	        <script>
			   	            Swal.fire({
			   	                icon: 'error',
			   	                title: 'error',
			   	                text: '${errorMsg}',
			   	                timer: 2000,
			   	                showConfirmButton: false
			   	            });
			   	        </script>
			   	    </c:if>
        <datalist id="projectIds">
            <c:forEach var="pid" items="${projectIds}">
                <option value="${pid}"></option>
            </c:forEach>
        </datalist>
    </div>

    <!-- Show details if project loaded -->
    <c:if test="${not empty project}">
        <div class="form-group">
            <label class="form-label">Description</label>
            <input type="text" name="description" class="form-input"
                   value="${project.description}" />
        </div>

        <div class="form-group">
            <label class="form-label">Start Date</label>
            <input type="date" id="startDate" name="startDate" class="form-input"
                   value="${project.startDate}" />
        </div>

        <div class="form-group">
            <label class="form-label">End Date</label>
            <input type="date" id="endDate" name="endDate" class="form-input"
                   value="${project.endDate}" />
        </div>

        <div class="form-group">
            <label class="form-label">Client</label>
            <input type="text" readonly name="client" class="form-input"
                   value="${project.client.clientId}" />
        </div>

        <!-- Buttons -->
        <div class="form-actions">
            <button type="submit" formaction="updateProject" class="btn btn-primary"
                    onclick="return validateDates();">Update</button>

            <button type="submit" formaction="deleteProject" class="btn btn-danger"">
                Delete
            </button>
        </div>
    </c:if>
</form>

