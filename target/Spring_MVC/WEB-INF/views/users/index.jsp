<%--
  Created by IntelliJ IDEA.
  User: RRA
  Date: 29.01.2026
  Time: 16:51
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>User Management</title>
    <style>
        table {width: 50%; border-collapse: collapse;}
        th, td {border: 1px solid black; padding: 8px; text-allign: left;}
        th { background-color: #f2f2f2; }
        tr:hover { background-color: #f5f5f5; }
        .btn { padding: 5px 10px; text-decoration: none; color: blue; }
    </style>
</head>
<body>
<h2>Users List</h2>
<a href="${pageContext.request.contextPath}/users/new">Add New User</a>
<br/><br/>
<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Actions</th>
    </tr>
    <c:forEach var="user" items="${users}">
        <tr>
            <td>${user.id}</td>
            <td>${user.name}</td>
            <td>${user.email}</td>
            <td>
                <a class="btn" href="${pageContext.request.contextPath}/users/edit?id=${user.id}">Edit</a>
                |
                <a class="btn" href="${pageContext.request.contextPath}/users/delete?id=${user.id}"
                   onclick="return confirm('Are you sure?')">Delete</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
