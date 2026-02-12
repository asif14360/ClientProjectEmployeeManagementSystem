<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Login</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/login.css">
</head>
<body>
<div class="card-container">
    <h2>Employee Login</h2>

    
    <form action="${pageContext.request.contextPath}/login" method="post" 
          class="${lockout ? 'disabled' : ''}">
        <label>Employee ID:</label>
        <input type="text" name="empId" placeholder="Enter Employee ID" 
               value="${param.empId}" required>

        <label>Email:</label>
        <input type="email" name="email" placeholder="Enter Email" 
               value="${param.email}" required>

        <button type="submit">Send OTP</button>
    </form>

  
    <c:if test="${showOtp}">
        <div class="otp-section ${lockout ? 'disabled' : ''}">
            <h2>Verify OTP</h2>
            <form action="${pageContext.request.contextPath}/validateOtp" method="post">
                <label>Enter OTP:</label>
                <input type="text" name="otp" placeholder="Enter OTP" required>
                <input type="hidden" name="email" value="${param.email}">
                <input type="hidden" name="empId" value="${param.empId}">
                <button type="submit">Verify OTP</button>
            </form>
        </div>
    </c:if>

    
    <c:if test="${not empty error}">
        <p class="error">${error}</p>
    </c:if>

  
    <c:if test="${not empty successMsg}">
        <p class="success">${successMsg}</p>
    </c:if>

    
    <c:if test="${lockout}">
        <div class="lock-message">
            Too many failed attempts. Please wait 
            <span id="countdown">${remainingSeconds}</span> seconds before retrying.
        </div>
        <script>
            let remaining = ${remainingSeconds};
            const countdownElem = document.getElementById("countdown");
            const timer = setInterval(() => {
                remaining--;
                countdownElem.textContent = remaining;
                if (remaining <= 0) {
                    clearInterval(timer);
                    location.reload();
                }
            }, 1000);
        </script>
    </c:if>
</div>
</body>
</html>
