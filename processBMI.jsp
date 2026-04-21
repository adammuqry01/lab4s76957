<%-- 
    Document   : processBMI
    Created on : 21 Apr 2026, 4:12:50?pm
    Author     : admuqry
--%>

<%
    String weightStr = request.getParameter("weight");
    String heightStr = request.getParameter("height");
    
    double weight = Double.parseDouble(weightStr);
    double height = Double.parseDouble(heightStr);
    
    // Logik: Elakkan bahagi dengan kosong
    if (height > 0) {
        // Kira BMI
        double bmi = weight / (height * height);
        
        // Tentukan Kategori
        String category = "";
        if (bmi < 18.5) {
            category = "Underweight";
        } else if (bmi <= 25) {
            category = "Normal";
        } else {
            category = "Overweight";
        }
%>
        <jsp:forward page="resultBMI.jsp">
            <jsp:param name="bmiValue" value="<%= String.valueOf(bmi) %>" />
            <jsp:param name="bmiCategory" value="<%= category %>" />
        </jsp:forward>
<%
    } else {
        out.println("Height cannot be zero!");
    }
%>
