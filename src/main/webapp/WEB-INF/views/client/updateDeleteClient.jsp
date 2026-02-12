<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<div class="card">
    <h2 class="card-title">Update / Delete Client</h2>

    <form action="updateDeleteClient" method="get" class="form-container">
        <!-- Select Client ID -->
        <div class="form-group">
            <label class="form-label">Select Client ID</label>
            <input list="clientIds" id="clientId" name="clientId" class="form-input"
                   value="${client.clientId}" required onchange="this.form.submit();" />

            <datalist id="clientIds">
                <c:forEach var="cid" items="${clientIds}">
                    <option value="${cid}"></option>
                </c:forEach>
            </datalist>
        </div>
    </form>

    <!-- Show details if client loaded -->
    <c:if test="${not empty client}">
        <form action="updateClient" method="post" class="form-container">
            <input type="hidden" name="clientId" value="${client.clientId}" />

            <div class="form-group">
                <label class="form-label">Client Name</label>
                <input type="text" name="clientName" class="form-input"
                       value="${client.clientName}" required />
            </div>

            <div class="form-group">
                <label class="form-label">Relationship Date</label>
                <input type="date" name="relationshipDate" class="form-input"
                       value="${client.relationshipDate}" required />
            </div>

            <!-- Contact Persons -->
            <h3 class="section-title">Contact Persons</h3>
            <c:forEach var="cp" items="${client.contactPersons}" varStatus="status">
                <div class="card contact-person">
                    <input type="hidden" name="contactPersons[${status.index}].contactPersonId"
                           value="${cp.contactPersonId}" />

                    <div class="form-group">
                        <label class="form-label">Name</label>
                        <input type="text" class="form-input"
                               name="contactPersons[${status.index}].contactPersonName"
                               value="${cp.contactPersonName}" required />
                    </div>

                    <div class="form-group">
                        <label class="form-label">Designation</label>
                        <input type="text" class="form-input"
                               name="contactPersons[${status.index}].contactPersonDesignation"
                               value="${cp.contactPersonDesignation}" />
                    </div>

                    <div class="form-group">
                        <label class="form-label">Mobile</label>
                        <input type="text" class="form-input"
                               name="contactPersons[${status.index}].contactPersonMobile"
                               value="${cp.contactPersonMobile}" required />
                    </div>

                    <div class="form-group">
                        <label class="form-label">Email</label>
                        <input type="email" class="form-input"
                               name="contactPersons[${status.index}].contactPersonEmail"
                               value="${cp.contactPersonEmail}" />
                    </div>
                </div>
            </c:forEach>

            <!-- Buttons -->
            <div class="form-actions" style="margin-top:20px;">
                <button type="submit" class="btn btn-primary">Update</button>
                <button type="button" onclick="confirmDelete('${client.clientId}')" class="btn btn-danger">
                    Delete
                </button>
            </div>
        </form>
    </c:if>
</div>

<!-- Success/Error Alerts -->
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

<c:if test="${not empty errorMsg}">
    <script>
        Swal.fire({
            icon: 'error',
            title: 'Error',
            text: '${errorMsg}',
            timer: 2000,
            showConfirmButton: false
        });
    </script>
</c:if>

<script>
function confirmDelete(clientId) {
    Swal.fire({
        title: "Are you sure?",
        text: "If you delete this client, all related projects will also be deleted!",
        icon: "warning",
        showCancelButton: true,
        confirmButtonColor: "#d33",
        cancelButtonColor: "#3085d6",
        confirmButtonText: "Yes, delete it!"
    }).then((result) => {
        if (result.isConfirmed) {
            const form = document.createElement("form");
            form.method = "post";
            form.action = "deleteClient";

            const input = document.createElement("input");
            input.type = "hidden";
            input.name = "clientId";
            input.value = clientId;

            form.appendChild(input);
            document.body.appendChild(form);
            form.submit();
        }
    });
}
</script>
