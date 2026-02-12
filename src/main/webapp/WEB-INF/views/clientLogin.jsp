<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Client Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/login.css">
</head>
<body>
<div class="card-container">
<h2>Client Login</h2>

<!-- Login Form -->
<form id="loginForm" action="${pageContext.request.contextPath}/loginClient" method="post">
    <label>Client ID:</label>
    <input type="text" name="clientId" placeholder="Enter Client ID" value="${param.clientId}" required>

    <label>Email:</label>
    <input type="email" name="email" placeholder="Enter Email" value="${param.email}" required>

    <button type="submit">Send OTP</button>
</form>

<!-- OTP Section -->
<c:if test="${showOtp}">
    <div class="otp-section">
        <h2>Verify OTP</h2>
        <form id="otpForm" action="${pageContext.request.contextPath}/validateClientOtp" method="post">
            <label>Enter OTP:</label>
            <input type="text" name="otp" placeholder="Enter OTP" required>
            <input type="hidden" name="email" value="${param.email}">
            <input type="hidden" name="clientId" value="${param.clientId}">
            <button type="submit">Verify OTP</button>
        </form>
    </div>
</c:if>

<!-- Error Message -->
<c:if test="${not empty error}">
    <p class="error">${error}</p>
</c:if>

<!-- Success Message -->
<c:if test="${not empty successMsg}">
    <p class="success">${successMsg}</p>
</c:if>

<!-- Lockout Message -->
<c:if test="${lockout}">
    <div class="lock-message">
        Too many failed attempts. Please wait 
        <span id="countdown">${remainingSeconds}</span> seconds before retrying.
    </div>
</c:if>
</div>
</body>
</html>
