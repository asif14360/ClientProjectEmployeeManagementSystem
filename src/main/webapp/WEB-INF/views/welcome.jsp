<%@ page contentType="text/html;charset=UTF-8" language="java" %>

    <meta charset="UTF-8">
    <title>Admin Content</title>
    <style>
        .content-box {
            padding: 30px;
            background: #f8f9fa;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            margin: 20px;
            text-align: center;
            font-family: 'Segoe UI', Tahoma, sans-serif;
        }
        .content-box h1 {
            color: #2c3e50;
            margin-bottom: 15px;
        }
        .content-box p {
            color: #555;
            font-size: 16px;
            line-height: 1.6;
        }
        .highlight {
            color: #3498db;
            font-weight: 600;
        }
    </style>
</head>
<body>
<div class="content-box">
    <h1>Welcome, <span class="highlight">Admin</span>!</h1>
    <p>
        You are logged into the <strong>Admin Dashboard</strong>.<br>
        From here you can manage:
    </p>
    <ul style="list-style:none; padding:0; margin-top:15px;">
        <li>👨‍💼 Employees</li>
        <li>👥 Clients</li>
        <li>📂 Projects</li>
    </ul>
    <p style="margin-top:20px;">
        Use the dashboard to access different sections and perform administrative tasks.
    </p>
</div>
