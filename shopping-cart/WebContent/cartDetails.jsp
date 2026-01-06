<%@ page language="java"
	contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page
	import="com.dev.service.impl.*, com.dev.service.*,com.dev.beans.*,java.util.*"%>

<!DOCTYPE html>
<html>
<head>
<title>Cart Details</title>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1">

<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>

<body style="background-color: #F0FFF0;">

<%
String userName = (String) session.getAttribute("username");
String password = (String) session.getAttribute("password");

if (userName == null || password == null) {
	response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
	return;
}

String addS = request.getParameter("add");
if (addS != null) {
	int add = Integer.parseInt(addS);
	String uid = request.getParameter("uid");
	String pid = request.getParameter("pid");
	int avail = Integer.parseInt(request.getParameter("avail"));
	int qty = Integer.parseInt(request.getParameter("qty"));

	CartServiceImpl cartSrv = new CartServiceImpl();

	if (add == 1 && qty + 1 <= avail) {
		cartSrv.addProductToCart(uid, pid, 1);
	} else if (add == 0) {
		cartSrv.removeProductFromCart(uid, pid);
	}
}
%>

<jsp:include page="header.jsp" />

<div class="container" style="margin-top:20px;">

	<h3 class="text-center" style="color:#4B0082; font-weight:bold;">
		🛒 Your Cart Items
	</h3>

	<div class="table-responsive">
		<table class="table table-bordered table-hover">

			<thead style="background-color:#4B0082; color:white;">
				<tr>
					<th>Image</th>
					<th>Product</th>
					<th>Price (₹)</th>
					<th>Quantity</th>
					<th>Add</th>
					<th>Remove</th>
					<th>Amount (₹)</th>
				</tr>
			</thead>

			<tbody style="background-color:white; font-weight:600;">
			<%
			CartServiceImpl cart = new CartServiceImpl();
			List<CartBean> items = cart.getAllCartItems(userName);
			double total = 0;

			for (CartBean item : items) {
				int q = item.getQuantity();
				if (q <= 0) continue;

				ProductBean p =
					new ProductServiceImpl().getProductDetails(item.getProdId());

				double amt = p.getProdPrice() * q;
				total += amt;
			%>

				<tr>
					<td>
						<img src="./ShowImage?pid=<%=p.getProdId()%>"
						     style="width:60px;height:60px;">
					</td>
					<td><%=p.getProdName()%></td>
					<td>₹ <%=p.getProdPrice()%></td>

					<td>
						<form method="post" action="./UpdateToCart" class="form-inline">
							<input type="number" name="pqty" value="<%=q%>"
								min="1" class="form-control" style="width:70px;">
							<input type="hidden" name="pid" value="<%=p.getProdId()%>">
							<button class="btn btn-sm btn-primary">Update</button>
						</form>
					</td>

					<td class="text-center">
						<a href="cartDetails.jsp?add=1&uid=<%=userName%>&pid=<%=p.getProdId()%>&avail=<%=p.getProdQuantity()%>&qty=<%=q%>">
							<i class="fa fa-plus-circle fa-lg text-success"></i>
						</a>
					</td>

					<td class="text-center">
						<a href="cartDetails.jsp?add=0&uid=<%=userName%>&pid=<%=p.getProdId()%>&avail=<%=p.getProdQuantity()%>&qty=<%=q%>">
							<i class="fa fa-minus-circle fa-lg text-danger"></i>
						</a>
					</td>

					<td>₹ <%=amt%></td>
				</tr>

			<% } %>

			<tr style="background:#f5f5f5; font-weight:bold;">
				<td colspan="6" class="text-right">Total Payable Amount :</td>
				<td>₹ <%=total%></td>
			</tr>

			<% if (total > 0) { %>
			<tr>
				<td colspan="4"></td>
				<td>
					<a href="userHome.jsp" class="btn btn-default btn-block">
						Continue Shopping
					</a>
				</td>
				<td colspan="2">
					<a href="payment.jsp?amount=<%=total%>"
					   class="btn btn-success btn-block">
						Pay ₹ <%=total%>
					</a>
				</td>
			</tr>
			<% } %>

			</tbody>
		</table>
	</div>
</div>

<%@ include file="footer.html"%>

</body>
</html>
