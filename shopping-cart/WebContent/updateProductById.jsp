<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Update Product</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<link rel="stylesheet"
    href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">

<link rel="stylesheet" href="css/changes.css">

<script
    src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>

<script
    src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

<!-- Inline CSS for professional update product box -->
<style>

/* ADDED ONLY FOR GAP BETWEEN CONTENT AND FOOTER */
.container {
    margin-bottom: 70px;
}

/* Professional Update Product Box */
.updateproduct-box {
    background-color: #ffffff; /* white background */
    border-radius: 15px;       /* rounded corners */
    box-shadow: 0 8px 20px rgba(0,0,0,0.15); /* subtle shadow */
    padding: 30px 25px;
    margin-top: 30px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.updateproduct-box:hover {
    transform: translateY(-3px); /* subtle lift on hover */
    box-shadow: 0 12px 25px rgba(0,0,0,0.2);
}

.updateproduct-box h3 {
    color: #007bff; /* blue for update */
    font-weight: 600;
    margin-bottom: 20px;
}

.updateproduct-box label {
    font-weight: 500;
    color: #555555;
}

.updateproduct-box .form-control {
    border-radius: 8px;
    box-shadow: none;
    border: 1px solid #ced4da;
    height: 45px;
}

.updateproduct-box .btn-danger,
.updateproduct-box .btn-info {
    font-weight: 600;
    border-radius: 8px;
    font-size: 16px;
}

</style>

</head>

<body style="background-color: #F0FFF0;">

<%

/* Checking the user credentials */
String userType = (String) session.getAttribute("usertype");
String userName = (String) session.getAttribute("username");
String password = (String) session.getAttribute("password");

if (userType == null || !userType.equals("admin")) {
    response.sendRedirect("login.jsp?message=Access Denied, Login As Admin!!");
    return;
} 
else if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    return;
}

String message = request.getParameter("message");

%>

<jsp:include page="header.jsp" />

<div class="container">
    <div class="row">

        <form action="updateProduct.jsp" method="post"
            class="col-md-4 col-md-offset-4 updateproduct-box">

            <div class="text-center">

                <h3>Product Update Form</h3>

                <% if (message != null) { %>

                    <p style="color: #007bff;"><%=message%></p>

                <% } %>

            </div>

            <div class="form-group">

                <label>Product Id</label>

                <input type="text" placeholder="Enter Product Id"
                    name="prodid" class="form-control" required>

            </div>

            <div class="row text-center">

                <div class="col-md-6" style="margin-bottom: 10px;">

                    <a href="adminViewProduct.jsp"
                        class="btn btn-info btn-block">Cancel</a>

                </div>

                <div class="col-md-6">

                    <button type="submit"
                        class="btn btn-danger btn-block">Update Product</button>

                </div>

            </div>

        </form>

    </div>
</div>

<%@ include file="footer.html"%>

</body>
</html>
