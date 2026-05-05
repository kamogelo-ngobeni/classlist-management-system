
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.model.entity.Student"%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get Class Composition Outcome Page</title>
    </head>
    <body>
        <h1>Get Class Composition Outcome</h1>
        <%
            List<Student> maleStudents = (List<Student>)request.getAttribute("maleStudents");
            List<Student> femaleStudents = (List<Student>)request.getAttribute("femaleStudents");
            Double avgAge = (Double)request.getAttribute("avgAge");
            Long numMales = (Long)request.getAttribute("numMales");
            Long numFemales = (Long)request.getAttribute("numFemales");
            String name, surname;
            Long studno;
            Integer age;
            Character gender;
        %>
        <p>
            Below are the class statistics:
        </p>
        <table>
            <tr>
                <td>Average age</td>
                <td><%=avgAge%></td>
            </tr>
            <tr>
                <td>Number of male students</td>
                <td><%=numMales%></td>
            </tr>
            <tr>
                <td>Number of female students</td>
                <td><%=numFemales%></td>
            </tr>
        </table>

        <%
            if(numMales > 0){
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
                for(int i = 0; i < maleStudents.size();i++){
                    student = maleStudents.get(i);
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

        <%
            if(numFemales > 0){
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
                for(int i = 0; i < femaleStudents.size();i++){
                    student = femaleStudents.get(i);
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