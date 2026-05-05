<%--
    Document   : edit_student
    Created on : 23 May 2025, 8:15:17 PM
    Author     : MemaniV
--%>

<%@page import="za.ac.tut.model.entity.Student"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Page</title>
    </head>
    <body>
        <h1>Edit</h1>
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
        <form action="EditStudentServlet.do" method="POST">
            <table>
                <tr>
                    <td>Name:</td>
                    <td><input type="text" value="<%=name%>" disabled=""/></td>
                    <td><input type="text" name="name"/></td>
                </tr>
                <tr>
                    <td>Surname:</td>
                    <td><input type="text" value="<%=surname%>" disabled=""/></td>
                    <td><input type="text" name="surname"/></td>
                </tr>
                <tr>
                    <td>Student number:</td>
                    <td><input type="text" value="<%=studno%>" disabled=""/></td>
                    <td><input type="text" value="<%=studno%>" name="studno" readonly=""/></td>
                </tr>
                <tr>
                    <td>Age:</td>
                    <td><input type="text" value="<%=age%>" disabled=""/></td>
                    <td><input type="text" name="age"></td>
                </tr>
                <tr>
                    <td>Gender:</td>
                    <td><input type="text" value="<%=gender%>" disabled=""/></td>
                    <td><input type="text" name="gender"/></td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="EDIT"/></td>
                </tr>
            </table>
        </form>
    </body>
</html>