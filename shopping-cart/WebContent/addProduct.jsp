<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Product</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<link rel="stylesheet"
    href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">

<script
    src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>

<script
    src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

<link rel="stylesheet" href="css/changes.css">

<!-- Inline CSS for professional product form -->
<style>
/* Professional Add Product Box */
.addproduct-box {
    background-color: #ffffff;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    padding: 30px 25px;
    margin-top: 30px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.addproduct-box:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.2);
}

.addproduct-box h2 {
    color: #007bff;
    font-weight: 600;
    margin-bottom: 20px;
}

.addproduct-box label {
    font-weight: 500;
    color: #555555;
}

.addproduct-box .form-control {
    border-radius: 8px;
    box-shadow: none;
    border: 1px solid #ced4da;
    height: 45px;
}

.addproduct-box textarea.form-control {
    height: auto;
}

.addproduct-box .btn-success {
    background-color: #28a745;
    border-color: #28a745;
    font-weight: 600;
    font-size: 16px;
    border-radius: 8px;
}

.addproduct-box .btn-success:hover {
    background-color: #218838;
    border-color: #1e7e34;
}

.addproduct-box .btn-danger {
    font-weight: 600;
    border-radius: 8px;
}

/* 🔥 ONLY NEW CSS ADDED FOR GAP – NO OTHER CHANGE */
.footer-gap {
    height: 80px;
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
    response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
}
else if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
}

String message = request.getParameter("message");
%>

<jsp:include page="header.jsp" />

<div class="container">
    <div class="row">

        <form action="./AddProductSrv" method="post" enctype="multipart/form-data" 
              class="col-md-6 col-md-offset-3 addproduct-box">

            <div class="text-center">
                <h2>Add Product Form</h2>

                <% if (message != null) { %>
                    <p style="color: #007bff;"><%=message%></p>
                <% } %>

            </div>

            <div class="row">
                <div class="col-md-6 form-group">
                    <label>Product Name</label>
                    <input type="text" placeholder="Enter Product Name" name="name" class="form-control" required>
                </div>

                <div class="col-md-6 form-group">
                    <label>Product Type</label>

                    <select name="type" class="form-control" required>
                        <option value="mobile">MOBILE</option>
                        <option value="tv">TV</option>
                        <option value="camera">CAMERA</option>
                        <option value="laptop">LAPTOP</option>
                        <option value="tablet">TABLET</option>
                        <option value="speaker">SPEAKER</option>
                        <option value="other">Some Other Appliances</option>
                    </select>

                </div>
            </div>

            <div class="form-group">
                <label>Product Description</label>
                <textarea name="info" class="form-control" required></textarea>
            </div>

            <div class="row">
                <div class="col-md-6 form-group">
                    <label>Unit Price</label>
                    <input type="number" placeholder="Enter Unit Price" name="price" class="form-control" required>
                </div>

                <div class="col-md-6 form-group">
                    <label>Stock Quantity</label>
                    <input type="number" placeholder="Enter Stock Quantity" name="quantity" class="form-control" required>
                </div>
            </div>

            <div class="form-group">
                <label>Product Image</label>
                <input type="file" name="image" class="form-control" required>
            </div>

            <div class="row">
                <div class="col-md-6 text-center" style="margin-bottom: 10px;">
                    <button type="reset" class="btn btn-danger">Reset</button>
                </div>

                <div class="col-md-6 text-center">
                    <button type="submit" class="btn btn-success">Add Product</button>
                </div>
            </div>

        </form>

    </div>
</div>

<!-- 🔥 GAP DIV ALREADY PRESENT – KEPT SAME -->
<div class="footer-gap"></div>

<%@ include file="footer.html"%>

</body>
</html>
