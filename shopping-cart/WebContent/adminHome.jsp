<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ page
    import="com.dev.service.impl.*,com.dev.service.*,com.dev.beans.*,java.util.*"%>

<!DOCTYPE html>
<html>
<head>
<title>Admin - View Products</title>

<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<link rel="stylesheet"
    href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">

<script
    src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script
    src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

<style>
/* ADDED ONLY FOR GAP BETWEEN CONTENT AND FOOTER */
.container {
    margin-bottom: 70px;
}
</style>

</head>

<body style="background-color:#F0FFF0;">

<%
    /* Admin session check */
    String userType = (String) session.getAttribute("usertype");
    String userName = (String) session.getAttribute("username");

    if (userType == null || !userType.equals("admin")) {
        response.sendRedirect("login.jsp?message=Access Denied, Login as Admin");
        return;
    }

    ProductServiceImpl prodDao = new ProductServiceImpl();
    List<ProductBean> products = prodDao.getAllProducts();
%>

<jsp:include page="header.jsp" />

<div class="container">

    <h3 class="text-center" style="font-weight:bold;">All Products</h3>

    <hr>

    <div class="row text-center">

        <% for (ProductBean product : products) { %>

        <!-- ONE PRODUCT CARD -->
        <div class="col-sm-4" style="margin-bottom:25px;">

            <div class="thumbnail">

                <img src="./ShowImage?pid=<%=product.getProdId()%>"
                     style="height:150px; max-width:180px;">

                <p class="productname">
                    <%=product.getProdName()%>
                    [ <%=product.getProdId()%> ]
                </p>

                <p class="productinfo">
                    <%=product.getProdInfo()%>
                </p>

                <p class="price">
                    Rs <%=product.getProdPrice()%>
                </p>

                <form method="post">

                    <button type="submit"
                        formaction="removeProduct?pid=<%=product.getProdId()%>"
                        class="btn btn-danger">
                        Remove Product
                    </button>

                    <button type="submit"
                        formaction="updateProductById.jsp?pid=<%=product.getProdId()%>"
                        class="btn btn-primary">
                        Update Product
                    </button>

                </form>

            </div>

        </div>

        <% } %>

    </div>

</div>

<%@ include file="footer.html"%>

</body>
</html>
