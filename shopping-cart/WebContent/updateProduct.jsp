<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page
    import="com.dev.service.impl.*, com.dev.service.*,com.dev.beans.*,java.util.*,javax.servlet.ServletOutputStream,java.io.*"%>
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
/* Professional Update Product Box */
.updateproduct-box {
    background-color: #ffffff;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    padding: 30px 25px;
    margin-top: 30px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.updateproduct-box:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.2);
}

.updateproduct-box h2 {
    color: #007bff;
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

.updateproduct-box textarea.form-control {
    height: auto;
}

.updateproduct-box .btn-success {
    background-color: #28a745;
    border-color: #28a745;
    font-weight: 600;
    font-size: 16px;
    border-radius: 8px;
}

.updateproduct-box .btn-success:hover {
    background-color: #218838;
    border-color: #1e7e34;
}

.updateproduct-box .btn-danger {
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
String prodid = request.getParameter("prodid");
ProductBean product = new ProductServiceImpl().getProductDetails(prodid);

if (prodid == null || product == null) {
    response.sendRedirect("updateProductById.jsp?message=Please Enter a valid product Id");
    return;
} else if (userType == null || !userType.equals("admin")) {
    response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
    return;
} else if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    return;
}

String message = request.getParameter("message");
%>

<jsp:include page="header.jsp" />

<div class="container">
    <div class="row">

        <form action="./UpdateProductSrv" method="post" class="col-md-6 col-md-offset-3 updateproduct-box">

            <div class="text-center">

                <img src="./ShowImage?pid=<%=product.getProdId()%>" alt="Product Image" height="100px" />

                <h2>Product Update Form</h2>

                <% if (message != null) { %>
                    <p style="color: #007bff;"><%=message%></p>
                <% } %>

            </div>

            <input type="hidden" name="pid" value="<%=product.getProdId()%>">

            <div class="row">
                <div class="col-md-6 form-group">

                    <label>Product Name</label>

                    <input type="text" placeholder="Enter Product Name" name="name" class="form-control" 
                           value="<%=product.getProdName()%>" required>

                </div>

                <div class="col-md-6 form-group">

                    <%
                        String ptype = product.getProdType();
                    %>

                    <label>Product Type</label>

                    <select name="type" class="form-control" required>

                        <option value="mobile" <%= "mobile".equalsIgnoreCase(ptype) ? "selected" : "" %>>MOBILE</option>

                        <option value="tv" <%= "tv".equalsIgnoreCase(ptype) ? "selected" : "" %>>TV</option>

                        <option value="camera" <%= "camera".equalsIgnoreCase(ptype) ? "selected" : "" %>>CAMERA</option>

                        <option value="laptop" <%= "laptop".equalsIgnoreCase(ptype) ? "selected" : "" %>>LAPTOP</option>

                        <option value="tablet" <%= "tablet".equalsIgnoreCase(ptype) ? "selected" : "" %>>TABLET</option>

                        <option value="speaker" <%= "speaker".equalsIgnoreCase(ptype) ? "selected" : "" %>>SPEAKER</option>

                        <option value="other" <%= "other".equalsIgnoreCase(ptype) ? "selected" : "" %>>Other Appliances</option>

                    </select>

                </div>
            </div>

            <div class="form-group">

                <label>Product Description</label>

                <textarea name="info" class="form-control" required><%=product.getProdInfo()%></textarea>

            </div>

            <div class="row">
                <div class="col-md-6 form-group">

                    <label>Unit Price</label>

                    <input type="number" value="<%=product.getProdPrice()%>" 
                           placeholder="Enter Unit Price" name="price" class="form-control" required>

                </div>

                <div class="col-md-6 form-group">

                    <label>Stock Quantity</label>

                    <input type="number" value="<%=product.getProdQuantity()%>" 
                           placeholder="Enter Stock Quantity" name="quantity" class="form-control" required>

                </div>
            </div>

            <div class="row text-center">
                <div class="col-md-4" style="margin-bottom: 10px;">

                    <button formaction="adminViewProduct.jsp" class="btn btn-danger">Cancel</button>

                </div>

                <div class="col-md-4">

                    <button type="submit" class="btn btn-success">Update Product</button>

                </div>
            </div>

        </form>

    </div>
</div>

<!-- 🔥 ONLY THIS DIV ADDED FOR GAP BEFORE FOOTER INCLUDE -->
<div class="footer-gap"></div>

<%@ include file="footer.html"%>

</body>
</html>
