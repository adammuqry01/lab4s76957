<%-- 
    Document   : subjectInfo
    Created on : 21 Apr 2026, 3:18:43 pm
    Author     : admuqry
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div style="border: 1px dashed #ccc; padding: 15px; background-color: #f9f9f9;">
    <h3>Subject Details (Included from subjectInfo.jsp)</h3>
    <p><strong>Subject Code:</strong> <%= request.getParameter("code") %></p>
    <p><strong>Subject Name:</strong> <%= request.getParameter("subject") %></p>
    <p><strong>Credit Hours:</strong> <%= request.getParameter("credit") %></p>
</div>
