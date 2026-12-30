<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee List - Employee Management System</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .navbar { background-color: #2c3e50; padding: 15px 30px; display: flex; align-items: center; justify-content: space-between; }
        .navbar h2 { color: #ffffff; margin: 0; font-size: 22px; }
        .nav-links a { color: #ecf0f1; text-decoration: none; margin-left: 20px; font-weight: 500; font-size: 16px; padding: 8px 14px; border-radius: 4px; transition: background 0.3s; }
        .nav-links a:hover, .nav-links a.active { background-color: #34495e; color: #3498db; }
        .container { max-width: 1000px; margin: 40px auto; background: #ffffff; padding: 30px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); }
        .header-section { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; }
        .search-box { display: flex; gap: 10px; }
        .search-input { padding: 8px 14px; border: 1px solid #ccc; border-radius: 4px; font-size: 14px; width: 250px; }
        .btn { display: inline-block; padding: 8px 16px; font-size: 14px; color: white; background-color: #3498db; border: none; border-radius: 4px; text-decoration: none; cursor: pointer; }
        .btn-success { background-color: #2ecc71; }
        .btn-danger { background-color: #e74c3c; }
        .btn-warning { background-color: #f39c12; }
        .btn-secondary { background-color: #95a5a6; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { padding: 12px 15px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #f8f9fa; color: #333; font-weight: 600; }
        tr:hover { background-color: #f1f5f9; }
        .action-links a { margin-right: 8px; font-weight: 500; text-decoration: none; padding: 4px 8px; border-radius: 3px; font-size: 13px; }
        .edit-link { background: #eaf2f8; color: #2980b9; }
        .delete-link { background: #fadbd8; color: #c0392b; }
        .empty-msg { text-align: center; color: #7f8c8d; font-style: italic; padding: 30px; }
    </style>
</head>
<body>

    <div class="navbar">
        <h2>Employee Management System</h2>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/add">Add Employee</a>
            <a href="${pageContext.request.contextPath}/list" class="active">View Employees</a>
            <a href="${pageContext.request.contextPath}/transfer">Transfer Salary</a>
        </div>
    </div>

    <div class="container">
        <div class="header-section">
            <h2>Employee List</h2>
            <a href="${pageContext.request.contextPath}/add" class="btn btn-success">➕ Add New Employee</a>
        </div>

        <!-- Search Form (Demonstrates Method Overloading: ID or Name) -->
        <form action="${pageContext.request.contextPath}/search" method="get" class="search-box" style="margin-bottom: 20px;">
            <input type="text" name="query" value="${searchQuery}" class="search-input" placeholder="Search by Employee ID or Name..." />
            <button type="submit" class="btn">🔍 Search</button>
            <c:if test="${not empty searchQuery}">
                <a href="${pageContext.request.contextPath}/list" class="btn btn-secondary">Reset</a>
            </c:if>
        </form>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Department</th>
                    <th>Salary (INR)</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${not empty employees}">
                        <c:forEach var="emp" items="${employees}">
                            <tr>
                                <td>${emp.id}</td>
                                <td><strong>${emp.name}</strong></td>
                                <td>${emp.email}</td>
                                <td>${emp.department}</td>
                                <td>₹ <fmt:formatNumber value="${emp.salary}" type="number" minFractionDigits="2" maxFractionDigits="2" /></td>
                                <td class="action-links">
                                    <a href="${pageContext.request.contextPath}/edit?id=${emp.id}" class="edit-link">✏️ Edit</a>
                                    <a href="${pageContext.request.contextPath}/delete?id=${emp.id}" class="delete-link" onclick="return confirm('Are you sure you want to delete employee: ${emp.name}?');">🗑️ Delete</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <tr>
                            <td colspan="6" class="empty-msg">No employees found. Click "Add New Employee" to insert records.</td>
                        </tr>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>

</body>
</html>
