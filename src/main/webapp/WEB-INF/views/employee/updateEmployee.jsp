<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<div class="card">
    <h2>Update / Delete Employee</h2>

    <c:if test="${not empty errorMsg}">
        <script>
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: '${errorMsg}'
            });
        </script>
    </c:if>

    <form id="updateForm" action="updateEmployee" method="post" class="form-container">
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

        <!-- Employee details -->
        <div class="form-group">
            <label class="form-label">Name</label>
            <input type="text" id="employeeName" name="employeeName" class="form-input"/>
        </div>
        <div class="form-group">
            <label class="form-label">Department</label>
            <input type="text" id="employeeDept" name="employeeDept" class="form-input"/>
        </div>
        <div class="form-group">
            <label class="form-label">Email</label>
            <input type="email" id="employeeEmail" name="employeeEmail" readonly class="form-input"/>
        </div>
        <div class="form-group">
            <label class="form-label">Phone</label>
            <input type="text" id="employeePhone" name="employeePhone" class="form-input"/>
        </div>
        <div class="form-group">
            <label class="form-label">Date of joining</label>
            <input type="date" id="employeeDateOfJoining" name="employeeDateOfJoining" class="form-input"/>
        </div>

        <!-- Buttons -->
        <button type="submit"  class="btn btn-primary">Update</button>
        <button type="button"  id="deleteBtn" class="btn btn-danger">Delete</button>
    </form>
</div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
$(document).ready(function(){
    // Load employee details
    $("#employeeId").change(function(){
        var empId = $(this).val();
        if(empId){
            $.ajax({
                url: "${pageContext.request.contextPath}/employee/getEmployeeById",
                type: "GET",
                data: { employeeId: empId },
                success: function(emp){
                    if(emp){
                        $("#employeeName").val(emp.employeeName);
                        $("#employeeDept").val(emp.employeeDept);
                        $("#employeeEmail").val(emp.employeeEmail);
                        $("#employeePhone").val(emp.employeePhone);
                        $("#employeeDateOfJoining").val(emp.employeeDateOfJoining);
                    }
                }
            });
        }
    });

    // Delete confirmation
    $("#deleteBtn").click(function(){
        var empId = $("#employeeId").val();
        if(!empId){
            Swal.fire("Please select an Employee ID first!");
            return;
        }

        Swal.fire({
            title: "Are you sure?",
            text: "You won't be able to recover this employee record!",
            icon: "warning",
            showCancelButton: true,
            confirmButtonText: "Yes, delete it!",
            cancelButtonText: "Cancel"
        }).then((result) => {
            if (result.isConfirmed) {
                window.location.href = "${pageContext.request.contextPath}/employee/delete?employeeId=" + empId;
            }
        });
    });
});
</script>
