<%-- 
    Document   : resultBMI
    Created on : 21 Apr 2026, 4:13:28?pm
    Author     : admuqry
--%>

<%@include file="header.jsp" %>

<div class="container" style="padding: 20px;">
    <h2>Your BMI Result</h2>
    <%
        double bmi = Double.parseDouble(request.getParameter("bmiValue"));
        String category = request.getParameter("bmiCategory");
    %>
    
    <div class="card" style="border: 1px solid #ccc; padding: 15px; width: 300px;">
        <p>Your BMI: <strong><%= String.format("%.2f", bmi) %></strong></p>
        <p>Category: <strong><%= category %></strong></p>
        <br>
        <a href="bmiCalculator.jsp">Calculate Again</a>
    </div>
</div>

<%@include file="footer.jsp" %>
