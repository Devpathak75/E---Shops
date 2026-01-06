<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page
    import="com.dev.service.impl.*,com.dev.service.*,com.dev.beans.*,java.util.*,javax.servlet.ServletOutputStream,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Payments</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet"
    href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<script
    src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script
    src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

<!-- Inline CSS for professional payment box -->
<style>
/* Professional payment form box */
.payment-box {
    background-color: #ffffff; /* white background */
    border-radius: 15px;       /* smooth rounded corners */
    box-shadow: 0 4px 20px rgba(0,0,0,0.15); /* subtle shadow for depth */
    padding: 30px 25px;
    margin-top: 30px;
    border: none; /* remove old border */
}

.payment-box img {
    height: 100px;
    margin-bottom: 15px;
}

.payment-box h2 {
    color: #007bff;
    font-weight: 600;
    margin-bottom: 25px;
}

.payment-box .form-control {
    border-radius: 8px;
    box-shadow: none;
    border: 1px solid #ced4da;
    height: 45px;
}

.payment-box .btn-success {
    background-color: #28a745;
    border-color: #28a745;
    font-weight: 600;
    font-size: 16px;
    border-radius: 8px;
}

.payment-box .btn-success:hover {
    background-color: #218838;
    border-color: #1e7e34;
}
</style>

</head>
<body style="background-color: #F0FFF0;">

<%
    /* Checking the user credentials */
    String userName = (String) session.getAttribute("username");
    String password = (String) session.getAttribute("password");

    if (userName == null || password == null) {
        response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    }

    String sAmount = request.getParameter("amount");
    double amount = 0;
    if (sAmount != null) {
        amount = Double.parseDouble(sAmount);
    }
%>

<jsp:include page="header.jsp" />

<div class="container">
    <div class="row">
        <form action="./OrderServlet" method="post" class="col-md-6 col-md-offset-3 payment-box">
            <div class="text-center">
                <img src="images/profile.jpg" alt="Payment Proceed" />
                <h2>Credit Card Payment</h2>
            </div>

            <div class="form-group">
                <label for="cardholder">Name of Card Holder</label>
                <input type="text" placeholder="Enter Card Holder Name"
                    name="cardholder" class="form-control" id="cardholder" required>
            </div>

            <div class="form-group">
                <label for="cardnumber">Enter Credit Card Number</label>
                <input type="number" placeholder="4242-4242-4242-4242" name="cardnumber"
                    class="form-control" id="cardnumber" required>
            </div>

            <div class="row">
                <div class="col-md-6 form-group">
                    <label for="expmonth">Expiry Month</label>
                    <input type="number" placeholder="MM" name="expmonth" class="form-control"
                        id="expmonth" min="1" max="12" required>
                </div>
                <div class="col-md-6 form-group">
                    <label for="expyear">Expiry Year</label>
                    <input type="number" placeholder="YYYY" name="expyear"
                        class="form-control" id="expyear" required>
                </div>
            </div>

            <div class="row">
                <div class="col-md-6 form-group">
                    <label for="cvv">Enter CVV</label>
                    <input type="number" placeholder="123" class="form-control"
                        id="cvv" name="cvv" required>
                    <input type="hidden" name="amount" value="<%=amount%>">
                </div>
                <div class="col-md-6 form-group">
                    <label>&nbsp;</label>
                    <button type="submit" class="form-control btn btn-success">
                        Pay : Rs <%=amount%>
                    </button>
                </div>
            </div>
        </form>
    </div>
</div>

<%@ include file="footer.html"%>

</body>
</html>
