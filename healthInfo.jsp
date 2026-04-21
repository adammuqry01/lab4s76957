<%-- 
    Document   : healthInfo
    Created on : 21 Apr 2026, 4:14:09?pm
    Author     : admuqry
--%>

<%@page import="java.util.ArrayList"%>
<%@include file="header.jsp" %>

<div class="container" style="padding: 20px;">
    <h2>BMI Categories Reference</h2>
    
    <%
        // Store categories in an ArrayList
        ArrayList<String> categories = new ArrayList<>();
        categories.add("Underweight: BMI less than 18.5");
        categories.add("Normal weight: BMI 18.5 to 25");
        categories.add("Overweight: BMI more than 25");
    %>

    <table border="1" cellpadding="10" style="border-collapse: collapse; width: 100%;">
        <tr style="background-color: #eee;">
            <th>No.</th>
            <th>Description</th>
        </tr>
        <% for(int i=0; i<categories.size(); i++) { %>
        <tr>
            <td><%= (i+1) %></td>
            <td><%= categories.get(i) %></td>
        </tr>
        <% } %>
    </table>
</div>

<%@include file="footer.jsp" %>
