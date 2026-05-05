<%--
    Document   : get_classlist_per_age_outcome
    Created on : 23 May 2025, 9:38:38 PM
    Author     : MemaniV
--%>

<%@page import="java.util.List"%>
<%@page import="za.ac.tut.model.entity.Student"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get Classlist Outcome Page</title>
    </head>
    <body>
        <h1>Get classlist outcome</h1>
        <%
            List<Student> students = (List<Student>)request.getAttribute("students");
            Long numStudentsPerAgeRange = (Long)request.getAttribute("numStudentsPerAgeRange");
            String name, surname;
            Long studno;
            Integer age;
            Character gender;
        %>
        <p>
            There are <b><%=numStudentsPerAgeRange%></b>
            students falling under the specified age group.
        </p>

        <%
            if(numStudentsPerAgeRange > 0){
        %>
        <table border="1">
            <th>No.</th>
            <th>Name</th>
            <th>Surname</th>
            <th>Student number</th>
            <th>Age</th>
            <th>Gender</th>
            <%
                Student student;
                for(int i = 0; i < students.size();i++){
                    student = students.get(i);
                    name = student.getName();
                    surname = student.getSurname();
                    studno = student.getId();
                    age = student.getAge();
                    gender = student.getGender();
            %>
                <tr>
                    <td><input type="text" value="<%=i+1%>" readonly=""/></td>
                    <td><input type="text" value="<%=name%>" readonly=""/></td>
                    <td><input type="text" value="<%=surname%>" readonly=""/></td>
                    <td><input type="text" value="<%=studno%>" readonly=""/></td>
                    <td><input type="text" value="<%=age%>" readonly=""/></td>
                    <td><input type="text" value="<%=gender%>" readonly=""/></td>
                </tr>
            <%
                }
            %>
        </table>
        <%
            }
        %>
        <ul>
            <li><a href="menu.html">Menu Page</a></li>
            <li><a href="index.html">Home Page</a></li>
        </ul>
    </body>
</html>