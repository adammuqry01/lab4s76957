<%-- 
    Document   : processInsuranceQuo
    Created on : 21 Apr 2026, 3:53:54 pm
    Author     : admuqry
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Insurance Quotation Result</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <div class="container">
        <div class="card">
            <h2>Insurance Quotation Result</h2>
            <hr>
            <%
                // Retrieve input values
                String icno = request.getParameter("icno");
                String name = request.getParameter("name");
                String coverage = request.getParameter("coverage");
                double price = Double.parseDouble(request.getParameter("price"));
                double ncdPerc = Double.parseDouble(request.getParameter("ncd"));

                // Business Logic Calculation
                // 1. Determine rate based on coverage
                double rate = (coverage.equals("comprehensive")) ? 0.05 : 0.02;
                
                // 2. Calculate initial premium
                double premium = price * rate;
                
                // 3. Calculate NCD amount
                double ncdAmount = premium * ncdPerc;
                
                // 4. Premium after NCD
                double afterNcd = premium - ncdAmount;
                
                // 5. Service Tax (SST 8%)
                double sst = afterNcd * 0.08;
                
                // 6. Total Payable
                double totalPayable = afterNcd + sst;
            %>

            <div class="info-box">
                <p><strong>Customer Name:</strong> <%= name %></p>
                <p><strong>IC No:</strong> <%= icno %></p>
                <p><strong>Coverage:</strong> <%= coverage.toUpperCase() %></p>
                <hr>
                <p>Basic Premium: RM <%= String.format("%.2f", premium) %></p>
                <p>NCD Discount (<%= (int)(ncdPerc*100) %>%): -RM <%= String.format("%.2f", ncdAmount) %></p>
                <p>SST (8%): RM <%= String.format("%.2f", sst) %></p>
                <h3 style="color: #2c3e50;">Total Payable: RM <%= String.format("%.2f", totalPayable) %></h3>
            </div>

            <br>
            <a href="insuranceQuotation.jsp" class="btn btn-submit" style="text-decoration:none;">Back</a>
        </div>
    </div>
</body>
</html>
