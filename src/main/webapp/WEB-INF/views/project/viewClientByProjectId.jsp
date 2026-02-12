<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />

<div class="card">
    <h2 class="card-title">Search Project</h2>

    <!-- Search Form -->
    <form action="viewClientInfo" method="get" class="form-container">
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
    <c:if test="${not empty client}">
		<table class="table">
		        <thead>
		            <tr>
		                <th>Client ID</th>
		                <th>Name</th>
		                <th>Relationship Date</th>
		                <th>Contact Persons</th>
						<th>Designation</th>
						<th>Email</th>
		            </tr>
		        </thead>
		        <tbody>
		           
		                <tr>
		                    <td>${client.clientId}</td>
		                    <td>${client.clientName}</td>
		                    <td>${client.relationshipDate}</td>
		                    <td>
		                        <c:forEach var="cp" items="${client.contactPersons}">
		                            ${cp.contactPersonName} (${cp.contactPersonMobile}) <br/>
		                       
		                    </td>
							<td>${cp.contactPersonDesignation}</td>
							<td>${cp.contactPersonEmail}</td>
							</c:forEach>
		                </tr>
		           
		        </tbody>
		    </table>
    </c:if>

    <!-- If Project Not Found -->
    
		<c:if test="${not empty errorMsg}">
		       <script>
		           Swal.fire({
		               icon: 'error',
		               title: 'Error',
		               text: '${errorMsg}'
		           });
		       </script>
		   </c:if>
   
</div>
