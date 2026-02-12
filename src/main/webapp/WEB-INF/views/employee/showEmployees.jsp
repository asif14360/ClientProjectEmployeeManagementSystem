<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />

<div class="card">
    <c:if test="${not empty successMsg}">
        <script>
            Swal.fire({
                icon: 'success',
                title: 'Success',
                text: '${successMsg}',
                timer: 2000,
                showConfirmButton: true 
            });
        </script>
    </c:if>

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

    <h2 class="card-title">All Employees Details</h2>

    <table class="table">
        <thead>
            <tr>
                <!-- 🔽 Sorting links added in headers -->
                <th style="width: 10%;">
                    Employee ID 
                    <a href="showEmployees?sortBy=employeeId&direction=asc">▲</a>
                    <a href="showEmployees?sortBy=employeeId&direction=desc">▼</a>
                </th>
                <th style="width: 15%;">
                    Name 
                    <a href="showEmployees?sortBy=employeeName&direction=asc">▲</a>
                    <a href="showEmployees?sortBy=employeeName&direction=desc">▼</a>
                </th>
                <th style="width: 12%;">
                    Department 
                    <a href="showEmployees?sortBy=employeeDept&direction=asc">▲</a>
                    <a href="showEmployees?sortBy=employeeDept&direction=desc">▼</a>
                </th>
                <th style="width: 20%;">
                    Email 
                    <a href="showEmployees?sortBy=employeeEmail&direction=asc">▲</a>
                    <a href="showEmployees?sortBy=employeeEmail&direction=desc">▼</a>
                </th>
                <th style="width: 13%;">
                    Phone 
                    <a href="showEmployees?sortBy=employeePhone&direction=asc">▲</a>
                    <a href="showEmployees?sortBy=employeePhone&direction=desc">▼</a>
                </th>
                <th style="width: 16%;">
                    Date of Joining 
                    <a href="showEmployees?sortBy=employeeDateOfJoining&direction=asc">▲</a>
                    <a href="showEmployees?sortBy=employeeDateOfJoining&direction=desc">▼</a>
                </th>
                <th style="width: 14%;">
                    Project ID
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
                    <c:choose>
                        <c:when test="${emp.project.projectId == null}">
                            <td style="color: red;">Not Assigned</td>
                        </c:when>
                        <c:otherwise>
                            <td style="color: green;">${emp.project.projectId}</td>
                        </c:otherwise>
                    </c:choose>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>
