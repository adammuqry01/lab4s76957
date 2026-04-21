<%-- 
    Document   : processCurrency
    Created on : 21 Apr 2026, 2:47:52 pm
    Author     : admuqry
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Conversion Result</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <div class="container">
        <div class="card">
            <h2>Conversion Result</h2>

            <%! 
                // 1. Define constant exchange rates using JSP Declaration
                final double USD = 0.25;
                final double EURO = 0.21;
                final double JPY = 40.0;
                final double SGD = 0.32;

                // 2. Method to calculate conversion
                private double calculateRate(String currency, int amount) {
                    double currencyChange = 0.0;
                    if (currency != null) {
                        if (currency.equals("1")) {
                            currencyChange = amount * USD;
                        } else if (currency.equals("2")) {
                            currencyChange = amount * EURO;
                        } else if (currency.equals("3")) {
                            currencyChange = amount * JPY;
                        } else {
                            currencyChange = amount * SGD;
                        }
                    }
                    return currencyChange;
                }
            %>

            <%
                // 3. Retrieve input values using JSP Scriptlet
                String currencyType = request.getParameter("currencyType");
                String amountRaw = request.getParameter("amount");
                int amount = 0;
                double total = 0;

                try {
                    if (amountRaw != null && !amountRaw.isEmpty()) {
                        // 4. Convert input into numeric data type
                        amount = Integer.parseInt(amountRaw);
                        // 5. Call the calculateRate() method
                        total = calculateRate(currencyType, amount);
                    }
                } catch (Exception e) {
                    amount = 0;
                }

                // Determine currency name for display
                String currencyName = "N/A";
                if ("1".equals(currencyType)) currencyName = "USD";
                else if ("2".equals(currencyType)) currencyName = "EURO";
                else if ("3".equals(currencyType)) currencyName = "JPY";
                else if ("4".equals(currencyType)) currencyName = "SGD";
            %>

            <div class="result-box">
                <label>Amount in Ringgit Malaysia (RM):</label>
                <p>RM <%= amount %></p>
                
                <label>Converted to (<%= currencyName %>):</label>
                <p><strong><%= String.format("%.2f", total) %></strong></p>
            </div>

            <br>
            <a href="currencyConversion.html" class="btn btn-submit" style="text-decoration:none;">Back to Converter</a>
        </div>
    </div>
</body>
</html>
