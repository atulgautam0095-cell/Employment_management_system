<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Management System - Home</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .navbar { background-color: #2c3e50; padding: 15px 30px; display: flex; align-items: center; justify-content: space-between; }
        .navbar h2 { color: #ffffff; margin: 0; font-size: 22px; }
        .nav-links a { color: #ecf0f1; text-decoration: none; margin-left: 20px; font-weight: 500; font-size: 16px; padding: 8px 14px; border-radius: 4px; transition: background 0.3s; }
        .nav-links a:hover, .nav-links a.active { background-color: #34495e; color: #3498db; }
        .container { max-width: 900px; margin: 50px auto; background: #ffffff; padding: 40px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); text-align: center; }
        .btn { display: inline-block; padding: 12px 24px; margin: 10px; font-size: 16px; color: white; background-color: #3498db; border: none; border-radius: 5px; text-decoration: none; cursor: pointer; transition: background 0.3s; }
        .btn:hover { background-color: #2980b9; }
        .btn-success { background-color: #2ecc71; }
        .btn-success:hover { background-color: #27ae60; }
        .btn-warning { background-color: #f39c12; }
        .btn-warning:hover { background-color: #d68910; }
        .concept-badge { display: inline-block; background: #e8f4fc; color: #2980b9; padding: 6px 12px; margin: 5px; border-radius: 20px; font-size: 13px; font-weight: 600; }
    </style>
</head>
<body>

    <div class="navbar">
        <h2>Employee Management System</h2>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/" class="active">Home</a>
            <a href="${pageContext.request.contextPath}/add">Add Employee</a>
            <a href="${pageContext.request.contextPath}/list">View Employees</a>
            <a href="${pageContext.request.contextPath}/transfer">Transfer Salary</a>
        </div>
    </div>

    <div class="container">
        <h1>Welcome to Employee Management System</h1>
        <p style="color: #555; font-size: 18px; margin-bottom: 30px;">
            A Spring Framework & Java Mini Project demonstrating Core Spring Concepts, Dependency Injection, Spring JDBC, Spring MVC, AOP, and Transaction Management.
        </p>

        <div style="margin-bottom: 40px;">
            <a href="${pageContext.request.contextPath}/add" class="btn btn-success">➕ Add Employee</a>
            <a href="${pageContext.request.contextPath}/list" class="btn">📋 View Employees</a>
            <a href="${pageContext.request.contextPath}/transfer" class="btn btn-warning">💸 Transfer Salary (Tx Demo)</a>
        </div>

        <hr style="border: 0; height: 1px; background: #eee; margin: 30px 0;">

        <h3>Practical Syllabus Concepts Demonstrated</h3>
        <div>
            <span class="concept-badge">Java Fundamentals</span>
            <span class="concept-badge">Method Overloading</span>
            <span class="concept-badge">Packages & Interfaces</span>
            <span class="concept-badge">Constructor DI</span>
            <span class="concept-badge">Setter DI</span>
            <span class="concept-badge">Spring JDBC (JdbcTemplate)</span>
            <span class="concept-badge">Spring MVC & ModelAndView</span>
            <span class="concept-badge">Spring AOP (Logging)</span>
            <span class="concept-badge">Declarative Transactions (@Transactional)</span>
        </div>
    </div>

</body>
</html>
