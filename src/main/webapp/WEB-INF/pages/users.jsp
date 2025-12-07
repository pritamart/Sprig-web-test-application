<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>User List</title>
</head>
<body>
<h2>User List</h2>

<c:if test="${empty data}">
    <p>No users found.</p>
</c:if>

<c:if test="${not empty data}">
    <table border="1" cellpadding="5" cellspacing="0">
        <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <td>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="user" items="${data}">
            <tr>
                <td>${user.id}</td>
                <td>${user.name}</td>
                <td>${user.email}</td>
                <td>
                    <!-- Edit Form - Only Name editable -->
                    <form action="${pageContext.request.contextPath}/user/edit" method="post" style="display:inline;">
                        <input type="hidden" name="id" value="${user.id}"/>
                        <input type="hidden" name="email" value="${user.email}"/>
                     <select name="name">
                     <option value="Alice">Alice</option>
                     <option value="Bob">Bob</option>
                     </select>
                        <button type="submit">Edit</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</c:if>
<div class="mt-3 container">
<p class="m-2">&nbsp; total ${total}</p>
    <a href="${pageContext.request.contextPath}/hello">Back to Main Page</a>
    </div>	

</body>
</html>
