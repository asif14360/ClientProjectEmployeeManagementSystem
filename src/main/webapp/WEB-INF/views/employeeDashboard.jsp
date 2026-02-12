0
                                                                 <!DOCTYPE html>
<html>
<head>
    <title>Employee Profile</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
   
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 0;
        }

        .wrapper {
            max-width: 900px;
            margin: 50px auto;
            padding: 20px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #3498db;
            color: #fff;
            padding: 15px 20px;
            border-radius: 10px 10px 0 0;
        }

        .topbar .logo {
            font-size: 20px;
            font-weight: bold;
        }

        .topbar button {
            background: #e74c3c;
            color: #fff;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }

        main {
            padding: 20px;
        }

        h2 {
            color: #333;
            margin-bottom: 25px;
        }

        .form-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-label {
            font-weight: bold;
            margin-bottom: 5px;
            color: #555;
        }

        .form-input {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            background-color: #fdfdfd;
        }

        .form-input[readonly] {
            background-color: #f7f7f7;
            color: #333;
        }

        @media(max-width: 600px) {
            .form-container {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<div class="wrapper">
    <!-- Topbar -->
    <header class="topbar">
        <div class="logo">Employee Dashboard</div>
        <form action="${pageContext.request.contextPath}/logout" method="get">
            <button type="submit">Logout</button>
        </form>
    </header>

    <!-- Main content -->
    <main>
        <h2>My Profile</h2>
        <form class="form-container">
            <div class="form-group">
                <label class="form-label">Name:</label>
                <input type="text" value="${employee.employeeName}" readonly class="form-input">
            </div>

            <div class="form-group">
                <label class="form-label">Department:</label>
                <input type="text" value="${employee.employeeDept}" readonly class="form-input">
            </div>

            <div class="form-group">
                <label class="form-label">Email:</label>
                <input type="email" value="${employee.employeeEmail}" readonly class="form-input">
            </div>

            <div class="form-group">
                <label class="form-label">Phone:</label>
                <input type="text" value="${employee.employeePhone}" readonly class="form-input">
            </div>

            <div class="form-group">
                <label class="form-label">Date of Joining:</label>
                <input type="text" value="${employee.employeeDateOfJoining}" readonly class="form-input">
            </div>

            <div class="form-group">
                <label class="form-label">Project:</label>
                <input type="text" value="${employee.project != null ? employee.project.description : 'Not Assigned'}" readonly class="form-input">
            </div>
        </form>
    </main>
</div>
</body>
</html>
