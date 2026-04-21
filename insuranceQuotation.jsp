<%-- 
    Document   : insuranceQuotation
    Created on : 21 Apr 2026, 3:58:54 pm
    Author     : admuqry
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Task 5: Insurance Quotation Form</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <div class="container">
        <div class="card">
            <h1>Insurance Quotation Form</h1>
            <form action="processInsuranceQuo.jsp" method="POST">
                <div class="form-group">
                    <label>IC No:</label>
                    <input type="text" name="icno" required>
                </div>
                <div class="form-group">
                    <label>Name:</label>
                    <input type="text" name="name" required>
                </div>
                <div class="form-group">
                    <label>Coverage Type:</label>
                    <select name="coverage" required>
                        <option value="comprehensive">Comprehensive</option>
                        <option value="thirdparty">Third Party</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Vehicle Price (RM):</label>
                    <input type="number" name="price" step="0.01" required>
                </div>
                <div class="form-group">
                    <label>NCD Rate:</label>
                    <select name="ncd" required>
                        <option value="0.0">0%</option>
                        <option value="0.25">25%</option>
                        <option value="0.30">30%</option>
                        <option value="0.38">38.33%</option>
                        <option value="0.45">45%</option>
                        <option value="0.55">55%</option>
                    </select>
                </div>
                <div class="button-group">
                    <button type="submit" class="btn btn-submit">Calculate</button>
                    <button type="reset" class="btn btn-cancel">Reset</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
