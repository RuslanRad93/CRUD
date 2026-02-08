<%--
  Created by IntelliJ IDEA.
  User: RRA
  Date: 30.01.2026
  Time: 1:20
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="from" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%--@elvariable id="user" type="web.models.User"--%>
<html>
<head>
    <title>User Form</title>
</head>
<body>
<h2>Save User</h2>
<form:form action="${pageContext.request.contextPath}/users" modelAttribute="user" method="POST">
    <form:hidden path="id"/>

<p>
    <label for="name"> Имя: </label>
    <form:input path="name" id="name"/>
        <%-- Под капотом: если в BindingResult есть ошибка для поля "name", этот тег её покажет --%>
    <form:errors path="name" cssStyle="color: red;"/>
</p>

    <p>
        <label for="email">Email:</label>
        <form:input path="email" id="email"/>
        <form:errors path="email" cssStyle="color:red;"/>
    </p>


    <input type="submit" value="Save"/>
</form:form>
<br/>
<a href="/users">Back to list</a>
</body>
</html>
