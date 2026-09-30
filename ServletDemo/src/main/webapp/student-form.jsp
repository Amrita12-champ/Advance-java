<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.demo.entity.Student" %>
<%
    Student student = (Student) request.getAttribute("student");
%>
<!DOCTYPE html>
<html>
<head><title><%= (student != null) ? "Edit Student" : "Add Student" %></title></head>
<body>
<h2><%= (student != null) ? "Edit Student" : "Add New Student" %></h2>

<form action="<%= (student != null) ? "update" : "insert" %>" method="post">
    <% if (student != null) { %>
    <input type="hidden" name="id" value="<%= student.getId() %>" />
    <% } %>

    <p>Name: <input type="text" name="name" value="<%= (student != null) ? student.getName() : "" %>" required /></p>
    <p>Email: <input type="email" name="email" value="<%= (student != null) ? student.getEmail() : "" %>" required /></p>
    <p>Course: <input type="text" name="course" value="<%= (student != null) ? student.getCourse() : "" %>" required /></p>

    <button type="submit">Save</button>
    <a href="list">Back to List</a>
</form>
</body>
</html>