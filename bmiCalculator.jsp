<%-- 
    Document   : bmiCalculator
    Created on : 21 Apr 2026, 4:11:52?pm
    Author     : admuqry
--%>

<%@include file="header.jsp" %>

<div class="container" style="padding: 20px;">
    <h2>BMI Calculator</h2>
    <form action="processBMI.jsp" method="POST">
        <label>Weight (kg):</label><br>
        <input type="number" name="weight" step="0.1" required><br><br>
        
        <label>Height (m):</label><br>
        <input type="number" name="height" step="0.01" required><br><br>
        
        <button type="submit">Calculate BMI</button>
    </form>
</div>

<%@include file="footer.jsp" %>
