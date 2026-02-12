<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome Page</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            margin-top: 100px;
            background-color: #f5f5f5;
        }
        h1 {
            color: #333;
            margin-bottom: 40px;
        }
        .btn {
            display: inline-block;
            margin: 15px;
            padding: 12px 25px;
            font-size: 18px;
            text-decoration: none;
            color: white;
            border-radius: 6px;
        }
        .admin-btn { background-color: #007bff; }
        .client-btn { background-color: #28a745; }
        .employee-btn { background-color: #ff9800; }
        .btn:hover { opacity: 0.8; }
    </style>
</head>
<body>
    <h1>Welcome to Our Application</h1>
    <a href="adminLogin" class="btn admin-btn">Admin Login</a>
    <a href="clientLogin" class="btn client-btn">Client Login</a>
    <a href="employeeLogin" class="btn employee-btn">Employee Login</a>
</body>
</html>
