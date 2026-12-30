<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Employee - Employee Management System</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .navbar { background-color: #2c3e50; padding: 15px 30px; display: flex; align-items: center; justify-content: space-between; }
        .navbar h2 { color: #ffffff; margin: 0; font-size: 22px; }
        .nav-links a { color: #ecf0f1; text-decoration: none; margin-left: 20px; font-weight: 500; font-size: 16px; padding: 8px 14px; border-radius: 4px; transition: background 0.3s; }
        .nav-links a:hover, .nav-links a.active { background-color: #34495e; color: #3498db; }
        .container { max-width: 600px; margin: 40px auto; background: #ffffff; padding: 35px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); }
        h2 { margin-top: 0; color: #2c3e50; }
        .form-group { margin-bottom: 20px; }
        label { display: block; font-weight: 600; margin-bottom: 8px; color: #333; }
        input[type="text"], input[type="email"], input[type="number"] { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px; font-size: 15px; box-sizing: border-box; }
        .btn-group { display: flex; gap: 10px; margin-top: 25px; }
        .btn { padding: 10px 20px; font-size: 15px; color: white; background-color: #3498db; border: none; border-radius: 4px; text-decoration: none; cursor: pointer; }
        .btn-success { background-color: #2ecc71; }
        .btn-secondary { background-color: #95a5a6; }
        .error-alert { background-color: #f8d7da; color: #721c24; padding: 12px 16px; border-radius: 4px; border: 1px solid #f5c6cb; margin-bottom: 20px; }
    </style>
</head>
<body>

    <div class="navbar">
        <h2>Employee Management System</h2>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/add" class="active">Add Employee</a>
            <a href="${pageContext.request.contextPath}/list">View Employees</a>
            <a href="${pageContext.request.contextPath}/transfer">Transfer Salary</a>
        </div>
    </div>

    <div class="container">
        <h2>Add New Employee</h2>

        <c:if test="${not empty errorMessage}">
            <div class="error-alert">
                ⚠️ ${errorMessage}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/save" method="post">
            <div class="form-group">
                <label for="name">Employee Name:</label>
                <input type="text" id="name" name="name" value="${employee.name}" placeholder="e.g. Rahul Sharma" required />
            </div>

            <div class="form-group">
                <label for="email">Email Address:</label>
                <input type="email" id="email" name="email" value="${employee.email}" placeholder="e.g. rahul@example.com" required />
            </div>

            <div class="form-group">
                <label for="department">Department:</label>
                <input type="text" id="department" name="department" value="${employee.department}" placeholder="e.g. IT, HR, Finance" required />
            </div>

            <div class="form-group">
                <label for="salary">Salary (INR):</label>
                <input type="number" step="0.01" id="salary" name="salary" value="${employee.salary}" placeholder="e.g. 50000.00" required />
            </div>

            <div class="btn-group">
                <button type="submit" class="btn btn-success">💾 Save Employee</button>
                <a href="${pageContext.request.contextPath}/list" class="btn btn-secondary">Cancel</a>
            </div>
        </form>
    </div>

</body>
</html>
