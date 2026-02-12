<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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

<div class="card">
    <h2 class="card-title">Clients List</h2>
    <table class="table">
        <thead>
            <tr>
                <th>Client ID</th>
                <th>Name</th>
                <th>Relationship Date</th>
                <th>Contact Persons</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="client" items="${clients}">
                <tr>
                    <td>${client.clientId}</td>
                    <td>${client.clientName}</td>
                    <td>${client.relationshipDate}</td>
                    <td>
                        <table class="table" style="margin:10px 0; background:#f8f9fa;">
                            <thead>
                                <tr>
                                    <th>Name</th>
                                    <th>Designation</th>
                                    <th>Mobile</th>
                                    <th>Email</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="cp" items="${client.contactPersons}">
                                    <tr>
                                        <td>${cp.contactPersonName}</td>
                                        <td>${cp.contactPersonDesignation}</td>
                                        <td>${cp.contactPersonMobile}</td>
                                        <td>${cp.contactPersonEmail}</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>
