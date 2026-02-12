<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>



    <h2 class="mb-4">Release Employee from Project</h2>

    <form action="releaseEmployeeProject" method="post" class="form-group">
        <div class="mb-3">
            <label for="employeeId" class="form-label">Select Employee</label>
            <select name="employeeId" id="employeeId" class="form-select" required>
                <option value="">-- Select Employee --</option>
                <c:forEach var="emp" items="${list}">
                    
                        <option value="${emp.employeeId}">
                            ${emp.employeeName} (Project: ${emp.project.description})
                        </option>
                   
                </c:forEach>
            </select>
        </div>

        <button type="submit" class="btn btn-danger">Release</button>
    </form>

    <!-- Success message -->
    <c:if test="${not empty successMsg}">
        <script>
            Swal.fire({
                icon: 'success',
                title: 'Success',
                text: '${successMsg}',
                timer: 2000,
                showConfirmButton: false
            });
        </script>
    </c:if>


