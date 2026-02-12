<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<div class="card">
    <h2 class="card-title">Search Project</h2>

    <!-- Search Form -->
    <form action="search" method="get" class="form-container">
        <div class="form-group">
            <label class="form-label">Enter Project ID</label>
            <input type="text" id="projectId" name="projectId" 
                   class="form-input" placeholder="Enter Project ID" required />
        </div>

        <div style="text-align:center; margin-top:20px;">
            <button type="submit" class="btn btn-primary">Search</button>
        </div>
    </form>

    <!-- If Project Found -->
    <c:if test="${not empty project}">
        <div class="card" style="margin-top:20px;">
            <h3 class="section-title">Project Details</h3>

            <div class="form-group">
                <label class="form-label">Project ID</label>
                <span class="form-input" style="display:block; font-weight:bold;">
                    ${project.projectId}
                </span>
            </div>

            <div class="form-group">
                <label class="form-label">Description</label>
                <span class="form-input" style="display:block;">
                    ${project.description}
                </span>
            </div>

            <div class="form-group">
                <label class="form-label">Start Date</label>
                <span class="form-input" style="display:block;">
                    ${project.startDate}
                </span>
            </div>

            <div class="form-group">
                <label class="form-label">End Date</label>
                <span class="form-input" style="display:block;">
                    ${project.endDate}
                </span>
            </div>

            <div class="form-group">
                <label class="form-label">Client ID</label>
                <span class="form-input" style="display:block;">
                    ${project.client.clientId}
                </span>
            </div>
        </div>
    </c:if>

    <!-- If Project Not Found -->
    
		<c:if test="${not empty errorMsg}">
		       <script>
		           Swal.fire({
		               icon: 'error',
		               title: 'Error',
		               text: '${errorMsg}'
		           });
		       </script>
		   </c:if>
   
</div>
