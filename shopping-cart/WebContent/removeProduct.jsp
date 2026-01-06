<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<title>Remove Product</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<link rel="stylesheet"
    href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">

<script
    src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script
    src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

<!-- Inline CSS for professional remove product box -->
<style>
/* Professional Remove Product Box */
.removeproduct-box {
    background-color: #ffffff;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    padding: 30px 25px;
    margin-top: 30px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.removeproduct-box:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.2);
}

.removeproduct-box h3 {
    color: #dc3545;
    font-weight: 600;
    margin-bottom: 20px;
}

.removeproduct-box label {
    font-weight: 500;
    color: #555555;
}

.removeproduct-box .form-control {
    border-radius: 8px;
    box-shadow: none;
    border: 1px solid #ced4da;
    height: 45px;
}

.removeproduct-box .btn-danger {
    font-weight: 600;
    border-radius: 8px;
    font-size: 16px;
}

.removeproduct-box .btn-info {
    font-weight: 600;
    border-radius: 8px;
    font-size: 16px;
}

/* 🔥 ONLY ADDED FOR GAP */
.footer-gap {
    height: 70px;
}
</style>

</head>
<body style="background-color: #F0FFF0;">

<%
String userType = (String) session.getAttribute("usertype");
String userName = (String) session.getAttribute("username");
String password = (String) session.getAttribute("password");

if (userType == null || !userType.equals("admin")) {
    response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
} else if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
}

String message = request.getParameter("message");
%>

<jsp:include page="header.jsp" />

<div class="container">
    <div class="row">
        <form action="./RemoveProductSrv" method="post" class="col-md-4 col-md-offset-4 removeproduct-box">

            <div class="text-center">
                <h3>Product Deletion Form</h3>

                <% if (message != null) { %>
                    <p style="color: #dc3545;"><%=message%></p>
                <% } %>

            </div>

            <div class="form-group">
                <label>Product Id</label>
                <input type="text" placeholder="Enter Product Id" name="prodid" class="form-control" required>
            </div>

            <div class="row text-center">
                <div class="col-md-6" style="margin-bottom: 10px;">
                    <a href="adminViewProduct.jsp" class="btn btn-info btn-block">Cancel</a>
                </div>

                <div class="col-md-6">
                    <button type="submit" class="btn btn-danger btn-block">Remove Product</button>
                </div>
            </div>

        </form>
    </div>
</div>

<!-- 🔥 ONLY THIS DIV ADDED -->
<div class="footer-gap"></div>

<%@ include file="footer.html"%>

</body>
</html>
