<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- External CSS link -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/admindashboard.css">
</head>
<body>

<div class="wrapper">
    <!-- Topbar -->
    <header class="topbar">
        <div class="logo">Admin Dashboard</div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Logout</a>
    </header>

    <!-- Sidebar + Content -->
    <div class="layout">
        <nav>
            <!-- Employee Management -->
            <a><b>Employee Management</b></a>
            <div class="submenu">
                <a href="${pageContext.request.contextPath}/employee/addEmployee">Add Employee</a>
                <a href="${pageContext.request.contextPath}/employee/showEmployees">View All Employees</a>
                <a href="${pageContext.request.contextPath}/employee/search">Search Employee</a>
                <a href="${pageContext.request.contextPath}/employee/update">Update/Delete Employee</a>
                <a href="${pageContext.request.contextPath}/employee/assignProject">Assign Project</a>
                <a href="${pageContext.request.contextPath}/employee/releaseProject">Release from Project</a>
                <a href="${pageContext.request.contextPath}/employee/projectDetails">View Project Details</a>
				<a href="${pageContext.request.contextPath}/employee/benchEmployee">Eployee on Bench</a>
            </div>

            <!-- Project Management -->
            <a><b>Project Management</b></a>
            <div class="submenu">
                <a href="${pageContext.request.contextPath}/project/add">Add Project</a>
                <a href="${pageContext.request.contextPath}/project/viewProjects">View All Projects</a>
                <a href="${pageContext.request.contextPath}/project/search">Search Project</a>
                <a href="${pageContext.request.contextPath}/project/viewClientInfo">View Client Info</a>
                <a href="${pageContext.request.contextPath}/project/projectEmployees">View Employees in Project</a>
                <a href="${pageContext.request.contextPath}/project/updateDeleteProject">Update/Delete Project</a>
               
            </div>

            <!-- Client Management -->
            <a><b>Client Management</b></a>
            <div class="submenu">
                <a href="${pageContext.request.contextPath}/client/add">Add Client</a>
                <a href="${pageContext.request.contextPath}/client/showClients">View All Clients</a>
                <a href="${pageContext.request.contextPath}/client/clientP                             rojects">View Projects for Client</a>
                <a href="${pageContext.request.contextPath}/client/updateDeleteClient">Update/Delete Client</a>
                
            </div>
        </nav>

        <main>
            <div id="mainContent">
                <jsp:include page="${contentPage}" />
            </div>
        </main>
    </div>
</div>

</body>
</html>
