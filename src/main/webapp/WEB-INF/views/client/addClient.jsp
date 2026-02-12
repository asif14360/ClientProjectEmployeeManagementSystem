<div class="card">
    <h2 class="card-title">Add New Client</h2>
    <form action="${pageContext.request.contextPath}/client/addClient" method="post" class="form-container">

        <!-- Client Fields -->
        <div class="form-group">
            <label class="form-label" for="clientId">Client ID</label>
            <input type="text" class="form-input" name="clientId" id="clientId" value="${clientId}" readonly />
        </div>                

        <div class="form-group">
            <label class="form-label" for="clientName">Client Name</label>
            <input type="text" class="form-input" name="clientName" id="clientName" required />
        </div>

        <div class="form-group">
            <label class="form-label" for="relationshipDate">Relationship Start Date</label>
            <input type="date" class="form-input" name="relationshipDate" id="relationshipDate" required />
        </div>

        <!-- Contact Persons -->
        <h3 class="section-title">Contact Persons</h3>
        <div id="contactPersons">
            <!-- Initial Contact Person -->
            <div class="contact-person">
                <div class="form-group">
                    <label class="form-label">Name</label>
                    <input type="text" class="form-input" name="contactPersons[0].contactPersonName" required />
                </div>

                <div class="form-group">
                    <label class="form-label">Designation</label>
                    <input type="text" class="form-input" name="contactPersons[0].contactPersonDesignation" />
                </div>

                <div class="form-group">
                    <label class="form-label">Mobile</label>
                    <input type="text" class="form-input" name="contactPersons[0].contactPersonMobile" required />
                </div>

                <div class="form-group">
                    <label class="form-label">Email</label>
                    <input type="email" class="form-input" name="contactPersons[0].contactPersonEmail" />
                </div>
            </div>
        </div>

        <button type="button" class="btn btn-secondary" onclick="addContactPerson()">+ Add Another Contact</button>

        <div class="form-actions" style="margin-top:20px;">
            <button type="submit" class="btn btn-primary">Submit</button>
        </div>
    </form>
</div>
<script>
function addContactPerson() {
    const container = document.getElementById("contactPersons");
    const index = container.getElementsByClassName("contact-person").length;

    const div = document.createElement("div");
    div.className = "contact-person";
    div.innerHTML = `
        <div class="form-group">
            <label class="form-label">Name</label>
            <input type="text" class="form-input" name="contactPersons[${index}].contactPersonName" required />
        </div>

        <div class="form-group">
            <label class="form-label">Designation</label>
            <input type="text" class="form-input" name="contactPersons[${index}].contactPersonDesignation" />
        </div>

        <div class="form-group">
            <label class="form-label">Mobile</label>
            <input type="text" class="form-input" name="contactPersons[${index}].contactPersonMobile" required />
        </div>

        <div class="form-group">
            <label class="form-label">Email</label>
            <input type="email" class="form-input" name="contactPersons[${index}].contactPersonEmail" />
        </div>

        <button type="button" class="btn btn-danger" onclick="removeContactPerson(this)">Delete</button>
        <hr />
    `;
    container.appendChild(div);
}

function removeContactPerson(button) {
    button.parentElement.remove();
    updateContactPersonIndexes();
}

function updateContactPersonIndexes() {
    const container = document.getElementById("contactPersons");
    const persons = container.getElementsByClassName("contact-person");

    for (let i = 0; i < persons.length; i++) {
        const inputs = persons[i].querySelectorAll("input");
        inputs.forEach(input => {
            const nameParts = input.name.split('.');
            nameParts[0] = `contactPersons[${i}]`;
            input.name = nameParts.join('.');
        });
    }
}
</script>