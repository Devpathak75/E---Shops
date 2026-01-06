<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page
	import="com.dev.service.impl.*,com.dev.service.*,com.dev.beans.*,java.util.*,javax.servlet.ServletOutputStream,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Order Details</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
<link rel="stylesheet" href="css/changes.css">

<style>
    body {
        background-color: #f8f9fa;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    /* Slightly smaller header */
    .order-title {
        color: #007bff;       /* blue color kept */
        font-size: 24px;      /* decreased from 28px to 24px */
        font-weight: bold;
        margin: 20px 0;       /* slightly smaller margin */
    }

    .table-container {
        padding: 20px 0;
    }

    .table {
        background-color: #fff;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 4px 10px rgba(0,0,0,0.05);
    }

    .table thead {
        background-color: #343a40;
        color: #fff;
        font-size: 14px;
        font-weight: 600;
    }

    .table tbody tr:hover {
        background-color: #f1f1f1;
        transition: background-color 0.3s;
    }

    .table tbody td {
        font-size: 15px;
        font-weight: 500;
        vertical-align: middle;
    }

    .product-img {
        width: 60px;
        height: 60px;
        object-fit: cover;
        border-radius: 5px;
    }

    .status-badge {
        padding: 5px 10px;
        border-radius: 12px;
        color: #fff;
        font-weight: bold;
        font-size: 13px;
    }

    .status-placed {
        background-color: #ffc107;
    }

    .status-shipped {
        background-color: #28a745;
    }

</style>
</head>
<body>

<%
	// Checking the user credentials
	String userName = (String) session.getAttribute("username");
	String password = (String) session.getAttribute("password");

	if (userName == null || password == null) {
		response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
	}

	OrderService dao = new OrderServiceImpl();
	List<OrderDetails> orders = dao.getAllOrderDetails(userName);
%>

<jsp:include page="header.jsp" />

<div class="container table-container">
    <div class="text-center order-title">Order Details</div>

    <div class="table-responsive">
        <table class="table table-hover">
            <thead>
                <tr>
                    <th>Picture</th>
                    <th>Product Name</th>
                    <th>Order ID</th>
                    <th>Quantity</th>
                    <th>Price (Rs)</th>
                    <th>Time</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                for (OrderDetails order : orders) {
                %>
                <tr>
                    <td><img src="./ShowImage?pid=<%=order.getProductId()%>" class="product-img"></td>
                    <td><%=order.getProdName()%></td>
                    <td><%=order.getOrderId()%></td>
                    <td><%=order.getQty()%></td>
                    <td><%=order.getAmount()%></td>
                    <td><%=order.getTime()%></td>
                    <td>
                        <span class="status-badge <%= order.getShipped() == 0 ? "status-placed" : "status-shipped" %>">
                            <%= order.getShipped() == 0 ? "ORDER PLACED" : "ORDER SHIPPED" %>
                        </span>
                    </td>
                </tr>
                <%
                }
                %>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="footer.html"%>
</body>
</html>
