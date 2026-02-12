<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />

<div class="card">
   
    <c:if test="${not empty errorMsg}">
        <script>
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: '${errorMsg}',
                timer: 2000,
                showConfirmButton: true 
            });
        </script>
    </c:if>

	<form action="projectEmployees" method="get" class="form-container">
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
	    <c:if test="${not empty employees}">
	
    <h2 class="card-title">Employee Details Working on Project :${project.projectId} </h2>

    <table class="table">
        <thead>
            <tr>
             
                <th style="width: 10%;">
                    Employee ID 
                  
                </th>
                <th style="width: 15%;">
                    Name 
                   
                </th>
                <th style="width: 12%;">
                    Department 
                    
                </th>
                <th style="width: 20%;">
                    Email 
                  
                </th>
                <th style="width: 13%;">
                    Phone 
                   
                </th>
                <th style="width: 16%;">
                    Date of Joining 
                   
                </th>
                
            </tr>
        </thead>
        <tbody>
            <c:forEach var="emp" items="${employees}">
                <tr>
                    <td>${emp.employeeId}</td>
                    <td>${emp.employeeName}</td>
                    <td>${emp.employeeDept}</td>
                    <td>${emp.employeeEmail}</td>
                    <td>${emp.employeePhone}</td>
                    <td>${emp.employeeDateOfJoining}</td>
                   
                </tr>
            </c:forEach>
        </tbody>
    </table>
	</c:if>
</div>
