<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.demo.entity.Student" %>
<!DOCTYPE html>
<html>
<head><title>Student List</title></head>
<body>
<h2>Student Management System</h2>
<a href="new">Add New Student</a>
<br><br>
<table border="1" cellpadding="8" cellspacing="0">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Course</th>
        <th>Actions</th>
    </tr>
    <%
        List<Student> list = (List<Student>) request.getAttribute("listStudent");
        if (list != null && !list.isEmpty()) {
            for (Student s : list) {
    %>
    <tr>
        <td><%= s.getId() %></td>
        <td><%= s.getName() %></td>
        <td><%= s.getEmail() %></td>
        <td><%= s.getCourse() %></td>
        <td>
            <a href="edit?id=<%= s.getId() %>">Edit</a> |
            <a href="delete?id=<%= s.getId() %>" onclick="return confirm('Are you sure you want to delete?');">Delete</a>
        </td>
    </tr>
    <%
        }
    } else {
    %>
    <tr>
        <td colspan="5">No records found.</td>
    </tr>
    <% } %>
</table>
</body>
</html>