<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="card">
    <h2 class="card-title">Add New Employee</h2>
    <form action="addEmployee" method="post" class="form-container">

        <div class="form-group">
            <label class="form-label">Employee ID</label>
            <input type="text" name="employeeId" class="form-input" readonly value="${employeeId}" />
        </div>

        <div class="form-group">
            <label class="form-label">Name</label>
            <input type="text" name="employeeName" class="form-input" required />
        </div>

        <div class="form-group">
            <label class="form-label">Department</label>
            <input type="text" name="employeeDept" class="form-input" required />
        </div>

        <div class="form-group">
            <label class="form-label">Email</label>
            <input type="email" id="employeeEmail" name="employeeEmail" class="form-input" required />
            <span id="emailError" style="color:red;"></span>
        </div>

        <div class="form-group">
            <label class="form-label">Phone</label>
            <input type="text" name="employeePhone" class="form-input" required />
        </div>

        <div class="form-group">
            <label class="form-label">Date of Joining</label>
            <input type="date" name="employeeDateOfJoining" class="form-input" required />
        </div>

        <button type="submit" id="submitBtn" class="btn btn-primary">Add Employee</button>
    </form>
</div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
$(document).ready(function() {
    $("#employeeEmail").blur(function() {
        var email = $(this).val();
        if (email) {
            $.ajax({
                url: "${pageContext.request.contextPath}/employee/checkEmail",
                type: "POST",
                data: { email: email },
                success: function(data) {
                    if (data === true) {
                        $("#emailError").text("❌ Email already exists!");
                        $("#submitBtn").prop("disabled", true);  // Disable button
                    } else {
                        $("#emailError").text("");
                        $("#submitBtn").prop("disabled", false); // Enable button
                    }
                },
                error: function(xhr, status, error) {
                    console.log("AJAX error:", error);
                }
            });
        }
    });
});
</script>