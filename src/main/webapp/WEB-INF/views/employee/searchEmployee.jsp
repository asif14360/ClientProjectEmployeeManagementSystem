<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

            <div id="mainContent">
                <h2 class="card-title">Search Employee</h2>
                
                <!-- Search Form -->
                <form action="searchEmployee" method="get" class="form-container">

                    <!-- Employee ID -->
                    <div class="form-group">
                        <label class="form-label" for="empId">Employee ID</label>
                        <input type="text" id="empId" name="empId" class="form-input"
                               placeholder="Enter Employee ID" oninput="clearOthers('empId')">
                    </div>

                    <div style="text-align:center; font-weight:bold; color:#7f8c8d;">OR</div>

                    <!-- Email -->
                    <div class="form-group">
                        <label class="form-label" for="empEmail">Email</label>
                        <input type="text" id="empEmail" name="empEmail" class="form-input"
                               placeholder="Enter Employee Email" oninput="clearOthers('empEmail')">
                    </div>

                    <div style="text-align:center; font-weight:bold; color:#7f8c8d;">OR</div>

                    <!-- Date Range -->
                    <div class="form-group">
                        <label class="form-label">Date of Joining</label>
                        <input type="date" id="fromDate" name="fromDate" class="form-input"
                               oninput="clearOthers('fromDate')">
                        <span>to</span>
                        <input type="date" id="toDate" name="toDate" class="form-input"
                               oninput="clearOthers('fromDate')">
                    </div>

                    <!-- Button Center -->
                    <div style="text-align:center; margin-top:20px;">
                        <button type="submit" class="btn btn-primary">Search</button>
                    </div>

                </form>
                
                <!-- Search Results -->
                <c:if test="${not empty employees}">
                    <h3 class="section-title">Search Results</h3>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Full Name</th>
                                <th>Department</th>
                                <th>Phone</th>
                                <th>Email</th>
								<th>DOJ</th>
							    <th>Project Assigned</th>
								
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="emp" items="${employees}">
                                <tr>
                                    <td>${emp.employeeId}</td>
                                    <td>${emp.employeeName}</td>
                                    <td>${emp.employeeDept}</td>
                                    <td>${emp.employeePhone}</td>
									<td>${emp.employeeEmail}</td>
									<td>${emp.employeeDateOfJoining}</td>
									
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty emp.project}">
                                                ${emp.project.projectId}-${emp.project.description}
                                            </c:when>
                                            <c:otherwise>
                                                Not Assigned
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:if>
                
                <c:if test="${empty employees && searched eq 'true'}">
                    <p style="color:#e74c3c; text-align:center; margin-top:20px; font-weight:bold;">
                        No employees found.
                    </p>
                </c:if>
                
            </div>
      
<script>
function clearOthers(activeField) {
    if(activeField === 'empId') {
        document.getElementById('empEmail').value = '';
        document.getElementById('fromDate').value = '';
        document.getElementById('toDate').value = '';
    }
    else if(activeField === 'empEmail') {
        document.getElementById('empId').value = '';
        document.getElementById('fromDate').value = '';
        document.getElementById('toDate').value = '';
    }
    else if(activeField === 'fromDate' || activeField === 'toDate') {
        document.getElementById('empId').value = '';
        document.getElementById('empEmail').value = '';
    }
}
</script>
