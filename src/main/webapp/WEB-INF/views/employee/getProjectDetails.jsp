<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<div class="card">
    <h2>Get Project Details of Employee</h2>

    <c:if test="${not empty errorMsg}">
        <script>
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: '${errorMsg}'
            });
        </script>
    </c:if>
	
    <form id="updateForm" action="getProjectDetails" method="post" class="form-container">
        <!-- Dropdown for IDs -->
        <div class="form-group">
            <label class="form-label">Select Employee ID</label>
            <input list="employeeIds" id="employeeId" name="employeeId" class="form-input" />

            <datalist id="employeeIds">
                <c:forEach var="empid" items="${ids}">
                    <option value="${empid}"></option>
                </c:forEach>
            </datalist>
        </div>
		<c:if test="${not empty project}">
		    
		
		<div class="card">
		    <h2 class="card-title">Project Details of  ${employeeId} </h2>

		    <!-- Project Id -->
		    <div class="form-group">
		        <label class="form-label">Project Id</label>
		        <span class="form-input" style="display:block; font-weight:bold; color:#2c3e50;">
		            ${project.projectId}
		        </span>
		        <input type="hidden" name="projectId" value="${project.projectId}"/>
		    </div>

		    <!-- Description -->
		    <div class="form-group">
		        <label class="form-label">Description</label>
		        <span class="form-input" style="display:block;">
		            ${project.description}
		        </span>
		        <input type="hidden" name="description" value="${project.description}"/>
		    </div>

		    <!-- Start Date -->
		    <div class="form-group">
		        <label class="form-label">Start Date</label>
		        <span class="form-input" style="display:block;">
		            ${project.startDate}
		        </span>
		        <input type="hidden" name="startDate" value="${project.startDate}"/>
		    </div>

		    <!-- End Date -->
		    <div class="form-group">
		        <label class="form-label">End Date</label>
		        <span class="form-input" style="display:block;">
		            ${project.endDate}
		        </span>
		        <input type="hidden" name="endDate" value="${project.endDate}"/>
		    </div>

		    <!-- Client -->
		    <div class="form-group">
		        <label class="form-label">Client</label>
		        <span class="form-input" style="display:block;">
		            ${project.client.clientId}
		        </span>
		        <input type="hidden" name="client" value="${project.client}"/>
		    </div>
		</div>

       
		</c:if>
    </form>
</div>
