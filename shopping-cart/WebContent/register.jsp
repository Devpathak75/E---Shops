<%@ page language="java" contentType="text/html; charset=ISO-8859-1" 
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<title>Register</title>

<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">

<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

<!-- Animate.css -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

<style>
/* Background animation */
body {
  background: linear-gradient(-45deg, #F0FFF0, #FFDEE9, #B5FFFC, #FFE5CC);
  background-size: 400% 400%;
  animation: gradientBG 10s ease infinite;
}

@keyframes gradientBG {
  0% {background-position: 0% 50%;}
  50% {background-position: 100% 50%;}
  100% {background-position: 0% 50%;}
}

/* ===== Register Box ===== */
form.register-box {
  border-radius: 20px;
  background-color: rgba(255, 255, 255, 0.95);
  padding: 35px 30px;
  width: 100%;
  max-width: 600px;
  box-shadow: 0 10px 25px rgba(0,0,0,0.25);
  text-align: center;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

/* Center container with MORE space from header */
.center-container {
  height: 80vh;
  display: flex;
  justify-content: center;
  align-items: center;
  margin-top: 80px;   /* 🔥 increased space from header */
}

/* 🔥 ONLY ADDED GAP CLASS */
.footer-gap {
  height: 80px;
}

/* Title */
form.register-box h2 {
  color: #007bff;
  font-weight: bold;
  margin-bottom: 25px;
}

/* Labels */
form.register-box label {
  font-weight: bold;
  color: #333;
  text-align: left;
  display: block;
  margin-bottom: 5px;
}

/* Inputs */
form.register-box input.form-control,
form.register-box textarea.form-control {
  border-radius: 6px;
  border: 1px solid #ccc;
  padding: 10px 12px;
  font-size: 14px;
  margin-bottom: 15px;
  height: 45px;
}

/* Textarea */
form.register-box textarea.form-control {
  height: 80px;
}

/* Buttons */
form.register-box button {
  border-radius: 6px;
  font-weight: bold;
  width: 100%;
  padding: 12px 0;
  font-size: 14px;
}

/* Register button */
form.register-box button.btn-success {
  background-color: #007bff;
  border-color: #007bff;
  color: #fff;
}

form.register-box button.btn-success:hover {
  background-color: #0056b3;
  box-shadow: 0 5px 15px rgba(0,0,0,0.3);
}

/* Reset button */
form.register-box button.btn-danger {
  background-color: #dc3545;
  border-color: #dc3545;
  color: #fff;
}

form.register-box button.btn-danger:hover {
  background-color: #a71d2a;
  box-shadow: 0 5px 15px rgba(0,0,0,0.3);
}

/* Message */
form.register-box p.animate__pulse {
  color: blue;
  font-weight: bold;
  font-size: 13px;
}
</style>
</head>

<body>

<%@ include file="header.jsp"%>

<%
String message = request.getParameter("message");
%>

<!-- Centered Register Form -->
<div class="container center-container">
	<form action="./RegisterSrv" method="post"
		class="register-box animate__animated animate__zoomIn">

		<div class="text-center" style="font-weight: bold;">
			<h2>Registration Form</h2>
			<%
			if (message != null) {
			%>
			<p class="animate__animated animate__pulse animate__infinite">
				<%=message%>
			</p>
			<%
			}
			%>
		</div>

		<div class="row">
			<div class="col-md-6 form-group">
				<label>Name</label>
				<input type="text" name="username" class="form-control" required>
			</div>
			<div class="col-md-6 form-group">
				<label>Email</label>
				<input type="email" name="email" class="form-control" required>
			</div>
		</div>

		<div class="form-group">
			<label>Address</label>
			<textarea name="address" class="form-control" required></textarea>
		</div>

		<div class="row">
			<div class="col-md-6 form-group">
				<label>Mobile</label>
				<input type="number" name="mobile" class="form-control" required>
			</div>
			<div class="col-md-6 form-group">
				<label>Pin Code</label>
				<input type="number" name="pincode" class="form-control" required>
			</div>
		</div>

		<div class="row">
			<div class="col-md-6 form-group">
				<label>Password</label>
				<input type="password" name="password" class="form-control" required>
			</div>
			<div class="col-md-6 form-group">
				<label>Confirm Password</label>
				<input type="password" name="confirmPassword" class="form-control" required>
			</div>
		</div>

		<div class="row text-center">
			<div class="col-md-6" style="margin-bottom: 5px;">
				<button type="reset" class="btn btn-danger">Reset</button>
			</div>
			<div class="col-md-6">
				<button type="submit" class="btn btn-success">Register</button>
			</div>
		</div>

	</form>
</div>

<!-- 🔥 ONLY THIS DIV INSERTED FOR GAP -->
<div class="footer-gap"></div>

<%@ include file="footer.html"%>

</body>
</html>
