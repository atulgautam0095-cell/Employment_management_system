<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Salary Transfer - Spring Transaction Demo</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .navbar { background-color: #2c3e50; padding: 15px 30px; display: flex; align-items: center; justify-content: space-between; }
        .navbar h2 { color: #ffffff; margin: 0; font-size: 22px; }
        .nav-links a { color: #ecf0f1; text-decoration: none; margin-left: 20px; font-weight: 500; font-size: 16px; padding: 8px 14px; border-radius: 4px; transition: background 0.3s; }
        .nav-links a:hover, .nav-links a.active { background-color: #34495e; color: #3498db; }
        .container { max-width: 650px; margin: 40px auto; background: #ffffff; padding: 35px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); }
        h2 { margin-top: 0; color: #2c3e50; }
        .note-box { background: #eef7fc; border-left: 4px solid #3498db; padding: 12px 15px; margin-bottom: 25px; border-radius: 0 4px 4px 0; font-size: 14px; color: #2c3e50; }
        .form-group { margin-bottom: 20px; }
        label { display: block; font-weight: 600; margin-bottom: 8px; color: #333; }
        select, input[type="number"] { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px; font-size: 15px; box-sizing: border-box; }
        .btn-group { display: flex; gap: 10px; margin-top: 25px; }
        .btn { padding: 10px 20px; font-size: 15px; color: white; background-color: #3498db; border: none; border-radius: 4px; text-decoration: none; cursor: pointer; }
        .btn-warning { background-color: #f39c12; }
        .btn-secondary { background-color: #95a5a6; }
        .success-alert { background-color: #d4edda; color: #155724; padding: 12px 16px; border-radius: 4px; border: 1px solid #c3e6cb; margin-bottom: 20px; }
        .error-alert { background-color: #f8d7da; color: #721c24; padding: 12px 16px; border-radius: 4px; border: 1px solid #f5c6cb; margin-bottom: 20px; }
    </style>
</head>
<body>

    <div class="navbar">
        <h2>Employee Management System</h2>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/add">Add Employee</a>
            <a href="${pageContext.request.contextPath}/list">View Employees</a>
            <a href="${pageContext.request.contextPath}/transfer" class="active">Transfer Salary</a>
        </div>
    </div>

    <div class="container">
        <h2>Salary Transfer (Spring Transaction Demo)</h2>

        <div class="note-box">
            💡 <strong>Spring Concept Demonstrated:</strong> Declarative Transaction Management (<code>@Transactional</code>). 
            If the sender's balance is insufficient or an invalid ID is given, the entire transfer rolls back atomically!
        </div>

        <c:if test="${not empty successMessage}">
            <div class="success-alert">
                ✅ ${successMessage}
            </div>
        </c:if>

        <c:if test="${not empty errorMessage}">
            <div class="error-alert">
                ❌ ${errorMessage}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/transfer" method="post">
            <div class="form-group">
                <label for="fromId">From Employee (Sender):</label>
                <select id="fromId" name="fromId" required>
                    <option value="">-- Select Sender Employee --</option>
                    <c:forEach var="emp" items="${employees}">
                        <option value="${emp.id}">[ID: ${emp.id}] ${emp.name} (Current Salary: ₹ ${emp.salary})</option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label for="toId">To Employee (Receiver):</label>
                <select id="toId" name="toId" required>
                    <option value="">-- Select Receiver Employee --</option>
                    <c:forEach var="emp" items="${employees}">
                        <option value="${emp.id}">[ID: ${emp.id}] ${emp.name} (Current Salary: ₹ ${emp.salary})</option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label for="amount">Transfer Amount (INR):</label>
                <input type="number" step="0.01" id="amount" name="amount" placeholder="e.g. 5000.00" required />
            </div>

            <div class="btn-group">
                <button type="submit" class="btn btn-warning">💸 Execute Salary Transfer</button>
                <a href="${pageContext.request.contextPath}/list" class="btn btn-secondary">Back to List</a>
            </div>
        </form>
    </div>

</body>
</html>
