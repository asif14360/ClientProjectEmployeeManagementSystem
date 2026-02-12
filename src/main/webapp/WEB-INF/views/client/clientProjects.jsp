<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<div class="card">
    <h2 class="card-title">View Projects by Client</h2>

    <!-- Select Client -->
    <div class="form-group">
        <label class="form-label">Select Client</label>
        <form action="clientProjects" method="get">
            <input list="clientIds" name="clientId" class="form-input" required
                   value="${selectedClientId}" onchange="this.form.submit();" />
            <datalist id="clientIds">
                <c:forEach var="cid" items="${clientIds}">
                    <option value="${cid}">${cid}</option>
                </c:forEach>
            </datalist>
        </form>
    </div>

    <!-- Show Projects if client selected -->
    <c:if test="${not empty projects}">
        <h3 class="section-title">Projects for Client: ${selectedClientId}</h3>
        <table class="table">
            <thead>
                <tr>
                    <th>Project ID</th>
                    <th>Description</th>
                    <th>Start Date</th>
                    <th>End Date</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="project" items="${projects}">
                    <tr>
                        <td>${project.projectId}</td>
                        <td>${project.description}</td>
                        <td>${project.startDate}</td>
                        <td>${project.endDate}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>
	<c:if test="${not empty errorMsg}">
	       <script>
	           Swal.fire({
	               icon: 'info',
	               title: 'Client Does Not Exists',
	               text: '${errorMsg}',
	               timer: 2000,
	               showConfirmButton: false
	           });
	       </script>
	   </c:if>
    <c:if test="${empty projects && not empty selectedClientId}">
        <script>
            Swal.fire({
                icon: 'info',
                title: 'No Projects Found',
                text: 'No projects available for client ${selectedClientId}',
                timer: 2000,
                showConfirmButton: false
            });
        </script>
    </c:if>
</div>
