<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page
	import="com.dev.service.impl.*,com.dev.beans.*,com.dev.service.*,java.util.*"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Admin Home</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
<link rel="stylesheet" href="css/changes.css">

<style>
    body {
        background-color: #f8f9fa;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .page-title {
        color: #700fb7; /* violet color */
        font-size: 24px;
        font-weight: bold;
        margin: 20px 0;
    }

    .table-container {
        padding: 20px 0;
    }

    .table {
        background-color: #ffffff;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }

    .table thead {
        background-color: #700fb7; /* violet header */
        color: white;
        font-size: 16px;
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

    .status-badge {
        padding: 5px 10px;
        border-radius: 12px;
        color: #fff;
        font-weight: bold;
        font-size: 13px;
        background-color: #6f42c1; /* violet badge */
    }

    .btn-ship {
        font-size: 13px;
        padding: 5px 12px;
    }

    .no-items-row {
        background-color: #6c757d;
        color: white;
        font-weight: bold;
        text-align: center;
    }
</style>
</head>
<body>

<%
	// Checking the user credentials
	String userType = (String) session.getAttribute("usertype");
	String userName = (String) session.getAttribute("username");
	String password = (String) session.getAttribute("password");

	if (userType == null || !userType.equals("admin")) {
		response.sendRedirect("loginFirst.jsp");
	}
	if (userName == null || password == null) {
		response.sendRedirect("loginFirst.jsp");
	}
%>

<jsp:include page="header.jsp" />

<div class="container table-container">
    <div class="text-center page-title">UnShipped Orders</div>

    <div class="table-responsive">
        <table class="table table-hover table-sm">
            <thead>
                <tr>
                    <th>Transaction ID</th>
                    <th>Product ID</th>
                    <th>User Email ID</th>
                    <th>Address</th>
                    <th>Quantity</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    OrderServiceImpl orderdao = new OrderServiceImpl();
                    List<OrderBean> orders = orderdao.getAllOrders();
                    int count = 0;
                    for (OrderBean order : orders) {
                        String transId = order.getTransactionId();
                        String prodId = order.getProductId();
                        int quantity = order.getQuantity();
                        int shipped = order.getShipped();
                        String userId = new TransServiceImpl().getUserId(transId);
                        String userAddr = new UserServiceImpl().getUserAddr(userId);
                        if (shipped == 0) {
                            count++;
                %>
                <tr>
                    <td><%=transId%></td>
                    <td><a href="./updateProduct.jsp?prodid=<%=prodId%>"><%=prodId%></a></td>
                    <td><%=userId%></td>
                    <td><%=userAddr%></td>
                    <td><%=quantity%></td>
                    <td><span class="status-badge">READY TO SHIP</span></td>
                    <td>
                        <a href="ShipmentServlet?orderid=<%=order.getTransactionId()%>&amount=<%=order.getAmount()%>&userid=<%=userId%>&prodid=<%=order.getProductId()%>"
                           class="btn btn-success btn-ship">SHIP NOW</a>
                    </td>
                </tr>
                <%
                        }
                    }
                    if (count == 0) {
                %>
                <tr class="no-items-row">
                    <td colspan="7">No Items Available</td>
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
