<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="com.dev.service.impl.*,com.dev.service.*"%>

<!DOCTYPE html>
<html>
<head>
<title>Logout Header</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
</head>
<body style="background-color: #F0FFF0;">

<!-- Left and Right Images -->
<div class="container-fluid text-center" style="margin-top: 60px;">
	<div class="row">
		<div class="col-sm-2">
			<img src="logo-left.png" alt="Left Image" class="img-responsive" style="max-height: 300px;">
		</div>
		<div class="col-sm-8">
			<!-- Search bar header stays same -->
			<div style="background: linear-gradient(to bottom, #1a237e, #3949ab, #5c6bc0); 
			            color: white; padding: 10px; border-radius: 8px; 
			            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);">
				<h2>E-Shop</h2>
				<h6>The Electronics Shop</h6>
				<form class="form-inline" action="index.jsp" method="get">
					<div class="input-group" style="box-shadow: 0 2px 6px rgba(0,0,0,0.3); border-radius: 8px;">
						<input type="text" class="form-control" size="40" name="search"
						       placeholder="Search Items" required
						       style="border: 1px solid #3949ab; border-radius: 8px 0 0 8px; height: 40px; font-size: 15px;">
						<div class="input-group-btn">
							<input type="submit" class="btn btn-danger"
							       value="Search"
							       style="border-radius: 0 8px 8px 0; height: 40px; font-size: 15px; background-color: #e53935; border: none;">
						</div>
					</div>
				</form>
				<p align="center" style="color: blue; font-weight: bold; margin-top: 5px; margin-bottom: 5px;" id="message"></p>
			</div>
			<!-- End of Search bar header -->
		</div>
		<div class="col-sm-2">
			<img src="logo-right.png" alt="Right Image" class="img-responsive" style="max-height: 600px;">
		</div>
	</div>
</div>

<%
/* Checking the user credentials */
String userType = (String) session.getAttribute("usertype");
%>

<!-- Top Navbar (DARK VIOLET) -->
<%
String navbarColor = "#4B0082"; // Dark Violet / Indigo
String linkColor = "white";
%>

<% if (userType == null) { %> <!-- LOGGED OUT -->
<nav class="navbar navbar-default navbar-fixed-top" style="background-color:<%=navbarColor%>; border:none;">
	<div class="container-fluid">
		<div class="navbar-header">
			<button type="button" class="navbar-toggle" data-toggle="collapse"
				data-target="#myNavbar">
				<span class="icon-bar" style="background-color:white;"></span>
				<span class="icon-bar" style="background-color:white;"></span>
				<span class="icon-bar" style="background-color:white;"></span>
			</button>
			<a class="navbar-brand" href="index.jsp"><span class="glyphicon glyphicon-home" style="color:<%=linkColor%>;"></span>&nbsp;E-Shop</a>
		</div>
		<div class="collapse navbar-collapse" id="myNavbar">
			<ul class="nav navbar-nav navbar-right">
				<li><a href="login.jsp" style="color:<%=linkColor%>;">Login</a></li>
				<li><a href="register.jsp" style="color:<%=linkColor%>;">Register</a></li>
				<li><a href="index.jsp" style="color:<%=linkColor%>;">Products</a></li>
				<li class="dropdown">
					<a class="dropdown-toggle" data-toggle="dropdown" href="#" style="color:<%=linkColor%>;">Category <span class="caret"></span></a>
					<ul class="dropdown-menu">
						<li><a href="index.jsp?type=recommended">*-* Recommended *-*</a></li>
						<li><a href="index.jsp?type=mobile">Mobile</a></li>
						<li><a href="index.jsp?type=tv">TV</a></li>
						<li><a href="index.jsp?type=laptop">Laptop</a></li>
						<li><a href="index.jsp?type=camera">Camera</a></li>
						<li><a href="index.jsp?type=speaker">Speaker</a></li>
						<li><a href="index.jsp?type=tablet">Tablet</a></li>
						<li><a href="index.jsp?type=cooler">Cooler</a></li>
						<li><a href="index.jsp?type=fan">Fan</a></li>
						<li><a href="index.jsp?type=Headphone">Headphone</a></li>
					</ul>
				</li>
			</ul>
		</div>
	</div>
</nav>
<% } else if ("customer".equalsIgnoreCase(userType)) { 
	int notf = new CartServiceImpl().getCartCount((String) session.getAttribute("username"));
%>
<nav class="navbar navbar-default navbar-fixed-top" style="background-color:<%=navbarColor%>; border:none;">
	<div class="container-fluid">
		<div class="navbar-header">
			<button type="button" class="navbar-toggle" data-toggle="collapse"
				data-target="#myNavbar">
				<span class="icon-bar" style="background-color:white;"></span>
				<span class="icon-bar" style="background-color:white;"></span>
				<span class="icon-bar" style="background-color:white;"></span>
			</button>
			<a class="navbar-brand" href="userHome.jsp"><span class="glyphicon glyphicon-home" style="color:<%=linkColor%>;"></span>&nbsp;E-Shop</a>
		</div>
		<div class="collapse navbar-collapse" id="myNavbar">
			<ul class="nav navbar-nav navbar-right">
				<li><a href="userHome.jsp" style="color:<%=linkColor%>;">Products</a></li>
				<li class="dropdown"><a class="dropdown-toggle" data-toggle="dropdown" href="#" style="color:<%=linkColor%>;">Category <span class="caret"></span></a>
					<ul class="dropdown-menu">
						<li><a href="userHome.jsp?type=recommended">*-* Recommended *-*</a></li>
						<li><a href="userHome.jsp?type=mobile">Mobile</a></li>
						<li><a href="userHome.jsp?type=tv">TV</a></li>
						<li><a href="userHome.jsp?type=laptop">Laptop</a></li>
						<li><a href="userHome.jsp?type=camera">Camera</a></li>
						<li><a href="userHome.jsp?type=speaker">Speaker</a></li>
						<li><a href="userHome.jsp?type=tablet">Tablets</a></li>
						<li><a href="userHome.jsp?type=cooler">Cooler</a></li>
						<li><a href="userHome.jsp?type=fan">Fan</a></li>
						<li><a href="userHome.jsp?type=Headphone">Headphone</a></li>
					</ul>
				</li>
				<% if (notf == 0) { %>
				<li><a href="cartDetails.jsp" style="color:<%=linkColor%>;">Cart</a></li>
				<% } else { %>
				<li><a href="cartDetails.jsp" style="color:<%=linkColor%>;" id="mycart"><i data-count="<%=notf%>" class="fa fa-shopping-cart fa-3x icon-white badge" style="background-color: #333;"></i></a></li>
				<% } %>
				<li><a href="orderDetails.jsp" style="color:<%=linkColor%>;">Orders</a></li>
				<li><a href="userProfile.jsp" style="color:<%=linkColor%>;">Profile</a></li>
				<li><a href="./LogoutSrv" style="color:<%=linkColor%>;">Logout</a></li>
			</ul>
		</div>
	</div>
</nav>
<% } else { // ADMIN %>
<nav class="navbar navbar-default navbar-fixed-top" style="background-color:<%=navbarColor%>; border:none;">
	<div class="container-fluid">
		<div class="navbar-header">
			<button type="button" class="navbar-toggle" data-toggle="collapse"
				data-target="#myNavbar">
				<span class="icon-bar" style="background-color:white;"></span>
				<span class="icon-bar" style="background-color:white;"></span>
				<span class="icon-bar" style="background-color:white;"></span>
			</button>
			<a class="navbar-brand" href="adminViewProduct.jsp"><span class="glyphicon glyphicon-home" style="color:<%=linkColor%>;"></span>&nbsp;E-Shop</a>
		</div>
		<div class="collapse navbar-collapse" id="myNavbar">
			<ul class="nav navbar-nav navbar-right">
				<li><a href="adminViewProduct.jsp" style="color:<%=linkColor%>;">Products</a></li>
				<li class="dropdown"><a class="dropdown-toggle" data-toggle="dropdown" href="#" style="color:<%=linkColor%>;">Category <span class="caret"></span></a>
					<ul class="dropdown-menu">
						<li><a href="adminViewProduct.jsp?type=recommended">*-* Recommended *-*</a></li>
						<li><a href="adminViewProduct.jsp?type=mobile">Mobile</a></li>
						<li><a href="adminViewProduct.jsp?type=tv">TV</a></li>
						<li><a href="adminViewProduct.jsp?type=laptop">Laptop</a></li>
						<li><a href="adminViewProduct.jsp?type=camera">Camera</a></li>
						<li><a href="adminViewProduct.jsp?type=speaker">Speaker</a></li>
						<li><a href="adminViewProduct.jsp?type=tablet">Tablets</a></li>
						<li><a href="adminViewProduct.jsp?type=cooler">Cooler</a></li>
						<li><a href="adminViewProduct.jsp?type=fan">Fan</a></li>
						<li><a href="adminViewProduct.jsp?type=Headphone">Headphone</a></li>
					</ul>
				</li>
				<li><a href="adminStock.jsp" style="color:<%=linkColor%>;">Stock</a></li>
				<li><a href="shippedItems.jsp" style="color:<%=linkColor%>;">Shipped</a></li>
				<li><a href="unshippedItems.jsp" style="color:<%=linkColor%>;">Orders</a></li>
				<li class="dropdown"><a class="dropdown-toggle" data-toggle="dropdown" href="#" style="color:<%=linkColor%>;">Update The Items <span class="caret"></span></a>
					<ul class="dropdown-menu">
						<li><a href="addProduct.jsp">Add The Product</a></li>
						<li><a href="removeProduct.jsp">Remove The Product</a></li>
						<li><a href="updateProductById.jsp">Update The Product</a></li>
					</ul>
				</li>
				<li><a href="./LogoutSrv" style="color:<%=linkColor%>;">Logout</a></li>
			</ul>
		</div>
	</div>
</nav>
<% } %>
<!-- End of Top Navbar -->
</body>
</html>
