<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<div class="card">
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
		<c:if test="${not empty projects}">
   <h2 class="card-title">All Projects</h2>
   <table class="table">
       <thead>
           <tr>
               <th>Project ID</th>
               <th>Description</th>
               <th>Start Date</th>
               <th>End Date</th>
               <th>Client Name</th>
           </tr>
       </thead>
       <tbody>
           <c:forEach var="proj" items="${projects}">
               <tr>
                   <td>${proj.projectId}</td>
                   <td>${proj.description}</td>
                   <td>${proj.startDate}</td>
                   <td>${proj.endDate}</td>
                   <td>${proj.client.clientName}</td>
               </tr>
           </c:forEach>
       </tbody>
   </table>
   </c:if>
   <c:if test="${empty projects}">
	No Project found at this time!!!
   </c:if>
</div>
