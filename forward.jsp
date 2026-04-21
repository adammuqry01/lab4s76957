<%-- 
    Document   : forward
    Created on : 21 Apr 2026, 3:32:10 pm
    Author     : admuqry
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Task 4: JSP Forward</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <h1>JSP Standard Action: Forward</h1>

    <jsp:forward page="forwardInfo.jsp">
        <jsp:param name="uname" value="Adam Muqri" />
        <jsp:param name="email" value="admuqry@gmail.com" />
        <jsp:param name="nationality" value="Malaysia" />
        <jsp:param name="background" value="Student" />
    </jsp:forward>
</body>
</html>
