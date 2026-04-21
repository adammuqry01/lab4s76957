<%-- 
    Document   : forwardInfo
    Created on : 21 Apr 2026, 3:36:45 pm
    Author     : admuqry
--%>

<<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Forwarded Information</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <div class="container">
        <div class="card">
            <h2>Forwarded Info</h2>
            <hr>
            
            <div class="info-box">
                <p><strong>Name:</strong> <%= request.getParameter("uname") %></p>
                <p><strong>Email:</strong> <%= request.getParameter("email") %></p>
                <p><strong>Nationality:</strong> <%= request.getParameter("nationality") %></p>
                <p><strong>Background:</strong> <%= request.getParameter("background") %></p>
            </div>
        </div>
    </div>
</body>
</html>
