<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Client Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/client.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
   
</head>
<body>
    <!-- Topbar -->
    <div class="topbar">
        <div class="logo">Client Dashboard</div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Logout</a>
    </div>

    <!-- Tabs -->
    <div class="tabs">
        <div class="tab active" data-tab="clientDetails">Client Details</div>
        <div class="tab" data-tab="projects">Projects</div>
    </div>

    <!-- Client Details -->
    <div id="clientDetails" class="tab-content active">
        <h3>Client Information</h3>
        <p><strong>Client ID:</strong> ${client.clientId}</p>
        <p><strong>Name:</strong> ${client.clientName}</p>
        <p><strong>Relationship Date:</strong> ${client.relationshipDate}</p>
        <h4>Contact Persons:</h4>
        <table>
            <tr>
                <th>Name</th>
                <th>Designation</th>
                <th>Mobile</th>
                <th>Email</th>
            </tr>
            <c:forEach var="cp" items="${client.contactPersons}">
                <tr>
                    <td>${cp.contactPersonName}</td>
                    <td>${cp.contactPersonDesignation}</td>
                    <td>${cp.contactPersonMobile}</td>
                    <td>${cp.contactPersonEmail}</td>
                </tr>
            </c:forEach>
        </table>
    </div>

    <!-- Projects -->
    <div id="projects" class="tab-content">
        <h3>Ongoing Projects</h3>
        <table>
            <tr>
                <th>Project ID</th>
                <th>Description</th>
                <th>Start Date</th>
                <th>End Date</th>
                <th>Employees</th>
            </tr>
            <c:forEach var="proj" items="${projects}">
                <tr>
                    <td>${proj.projectId}</td>
                    <td>${proj.description}</td>
                    <td>${proj.startDate}</td>
                    <td>${proj.endDate}</td>
                    <td>
                        <c:forEach var="emp" items="${employees}">
                            <c:if test="${emp.project.projectId eq proj.projectId}">
                                <p>${emp.employeeName} (${emp.employeeDept})</p>
                            </c:if>
                        </c:forEach>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>

    <script>
        $(document).ready(function() {
            $('.tab').click(function() {
                var tabId = $(this).data('tab');
                $('.tab').removeClass('active');
                $(this).addClass('active');
                $('.tab-content').removeClass('active');
                $('#' + tabId).addClass('active');
            });
        });
    </script>
</body>
</html>
