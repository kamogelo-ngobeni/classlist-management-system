<%--
    Document   : find_outcome
    Created on : 23 May 2025, 7:54:25 PM
    Author     : MemaniV
--%>

<%@page import="za.ac.tut.model.entity.Student"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Find Outcome Page</title>
    </head>
    <body>
        <h1>Find outcome</h1>
        <%
            Student student = (Student)request.getAttribute("student");
            String name = student.getName();
            String surname = student.getSurname();
            Long studno = student.getId();
            Integer age = student.getAge();
            Character gender = student.getGender();
        %>
        <p>
            Below are the details of the student.
        </p>
        <table>
            <tr>
                <td>Name:</td>
                <td><%=name%></td>
            </tr>
            <tr>
                <td>Surname:</td>
                <td><%=surname%></td>
            </tr>
            <tr>
                <td>Student number:</td>
                <td><%=studno%></td>
            </tr>
            <tr>
                <td>Age:</td>
                <td><%=age%></td>
            </tr>
            <tr>
                <td>Gender:</td>
                <td><%=gender%></td>
            </tr>
        </table>
        <ul>
            <li><a href="menu.html">Menu Page</a></li>
            <li><a href="index.html">Home Page</a></li>
        </ul>
    </body>
</html>