<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page
	import="com.dev.service.impl.*, com.dev.service.*,com.dev.beans.*,java.util.*,javax.servlet.ServletOutputStream,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Product Stocks</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

<!-- Professional Styling -->
<style>
.stock-box {
	background-color: #ffffff;
	border-radius: 12px;
	padding: 20px;
	box-shadow: 0 6px 16px rgba(0, 0, 0, 0.15);
	margin-top: 25px;
}

.stock-title {
	text-align: center;
	font-size: 26px;
	font-weight: bold;
	color: #4a148c;
	margin-bottom: 20px;
}

.table thead {
	background-color: #4a148c;
	color: white;
}

.table tbody tr:hover {
	background-color: #f3e5f5;
}

.btn-update {
	background-color: #3949ab;
	color: white;
}

.btn-update:hover {
	background-color: #283593;
	color: white;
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
	} else if (userName == null || password == null) {
		response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
	}
	%>

	<jsp:include page="header.jsp" />

	<div class="container-fluid">
		<div class="stock-box">

			<div class="stock-title">Admin Stock Management</div>

			<div class="table-responsive">
				<table class="table table-bordered table-hover text-center">
					<thead>
						<tr>
							<th>Image</th>
							<th>Product ID</th>
							<th>Name</th>
							<th>Type</th>
							<th>Price</th>
							<th>Sold Qty</th>
							<th>Stock Qty</th>
							<th colspan="2">Actions</th>
						</tr>
					</thead>

					<tbody>
						<%
						ProductServiceImpl productDao = new ProductServiceImpl();
						List<ProductBean> products = productDao.getAllProducts();

						for (ProductBean product : products) {
						%>

						<tr>
							<td>
								<img src="./ShowImage?pid=<%=product.getProdId()%>"
									style="width: 55px; height: 55px; border-radius: 6px;">
							</td>

							<td>
								<a href="./updateProduct.jsp?prodid=<%=product.getProdId()%>">
									<%=product.getProdId()%>
								</a>
							</td>

							<%
							String name = product.getProdName();
							name = name.substring(0, Math.min(name.length(), 25)) + "..";
							%>

							<td><%=name%></td>
							<td><%=product.getProdType().toUpperCase()%></td>
							<td>₹ <%=product.getProdPrice()%></td>
							<td><%=new OrderServiceImpl().countSoldItem(product.getProdId())%></td>
							<td><%=product.getProdQuantity()%></td>

							<td>
								<form method="post">
									<button type="submit"
										formaction="updateProduct.jsp?prodid=<%=product.getProdId()%>"
										class="btn btn-update btn-sm">
										Update
									</button>
								</form>
							</td>

							<td>
								<form method="post">
									<button type="submit"
										formaction="./RemoveProductSrv?prodid=<%=product.getProdId()%>"
										class="btn btn-danger btn-sm">
										Remove
									</button>
								</form>
							</td>
						</tr>

						<%
						}
						if (products.size() == 0) {
						%>
						<tr>
							<td colspan="9" style="font-weight: bold; color: red;">
								No Products Available
							</td>
						</tr>
						<%
						}
						%>
					</tbody>

				</table>
			</div>

		</div>
	</div>

	<br><br>

	<%@ include file="footer.html"%>

</body>
</html>
