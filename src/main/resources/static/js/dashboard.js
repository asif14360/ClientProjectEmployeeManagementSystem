// dashboard.js

// Function to dynamically load pages into the content area
function loadPage(pageName) {
    $("#content-area").html("<p>Loading...</p>");

    $.get("/content", { page: pageName })
        .done(function (data) {
            $("#content-area").html(data);
        })
        .fail(function () {
            $("#content-area").html("<p style='color:red;'>Error loading page.</p>");
        });
}
