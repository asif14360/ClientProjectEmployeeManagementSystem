<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />

<div class="card">
    

    <h2 class="card-title">Employees On Bench</h2>
	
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
            <c:forEach var="emp" items="${list}">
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
</div>
