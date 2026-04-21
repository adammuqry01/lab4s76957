<%-- 
    Document   : processCustomer
    Created on : 21 Apr 2026, 2:24:50 pm
    Author     : admuqry
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Discount Result</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <div class="container">
        <h1>Transaction Summary</h1>
        <div class="card">
            <%
                String customerCode = request.getParameter("customerCode");
                String customerTypeStr = request.getParameter("customerType");
                String quantityStr = request.getParameter("quantity");

                int customerType = Integer.parseInt(customerTypeStr);
                int quantity = Integer.parseInt(quantityStr);
                
                double unitPrice = 50.00; 
                double totalPrice = 0.0;
                double discount = 0.0;
                String typeName = "";

                if (customerType == 2) {
                    typeName = "Privilege Customer";
                    totalPrice = (unitPrice * quantity) * 0.90;
                    discount = (unitPrice * quantity) * 0.10;
                } else {
                    typeName = "Normal Customer";
                    totalPrice = (unitPrice * quantity);
                    discount = 0.0;
                }
            %>

            <div class="result-display">
                <p><strong>Customer Code:</strong> <%= customerCode %></p>
                <p><strong>Customer Type:</strong> <%= typeName %></p>
                <p><strong>Quantity:</strong> <%= quantity %></p>
                <hr>
                <p><strong>Unit Price:</strong> RM <%= String.format("%.2f", unitPrice) %></p>
                <p><strong>Total Discount:</strong> RM <%= String.format("%.2f", discount) %></p>
                <h3 class="total">Total Payment: RM <%= String.format("%.2f", totalPrice) %></h3>
            </div>

            <div class="button-group" style="margin-top: 20px;">
                <a href="customer.html" class="btn btn-submit" style="text-decoration: none; text-align: center; display: inline-block;">Back to Form</a>
            </div>
        </div>
    </div>
</body>
</html>
