<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error - Employee Management System</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .navbar { background-color: #2c3e50; padding: 15px 30px; display: flex; align-items: center; justify-content: space-between; }
        .navbar h2 { color: #ffffff; margin: 0; font-size: 22px; }
        .container { max-width: 600px; margin: 50px auto; background: #ffffff; padding: 35px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); text-align: center; }
        .error-title { color: #c0392b; margin-top: 0; }
        .error-msg { background: #fadbd8; color: #78281f; padding: 15px; border-radius: 4px; margin: 20px 0; font-size: 16px; }
        .btn { display: inline-block; padding: 10px 20px; font-size: 15px; color: white; background-color: #3498db; border: none; border-radius: 4px; text-decoration: none; cursor: pointer; }
    </style>
</head>
<body>

    <div class="navbar">
        <h2>Employee Management System</h2>
    </div>

    <div class="container">
        <h2 class="error-title">⚠️ Application Error</h2>

        <div class="error-msg">
            <c:choose>
                <c:when test="${not empty errorMessage}">
                    ${errorMessage}
                </c:when>
                <c:otherwise>
                    An unexpected error occurred. Please try again.
                </c:otherwise>
            </c:choose>
        </div>

        <a href="${pageContext.request.contextPath}/list" class="btn">Return to Employee List</a>
    </div>

</body>
</html>
