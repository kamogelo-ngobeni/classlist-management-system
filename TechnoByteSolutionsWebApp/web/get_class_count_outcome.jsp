<%--
    Document   : get_class_count_outcome
    Created on : 24 May 2025, 12:16:30 PM
    Author     : MemaniV
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Class Count Outcome Page</title>
    </head>
    <body>
        <h1>Class Count outcome</h1>
        <%
            Integer cnt = (Integer)request.getAttribute("cnt");
        %>
        <p>
            There are <b><%=cnt%></b> students in the class list.
        </p>
        <ul>
            <li><a href="menu.html">Menu Page</a></li>
            <li><a href="index.html">Home Page</a></li>
        </ul>
    </body>
</html>