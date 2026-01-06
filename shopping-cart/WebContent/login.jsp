<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

<!-- Animate.css for cool animations -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

<style>
/* Background animation (gradient moving) */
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

/* Professional Login Box */
form.login-box {
  border: 2px solid #333333;
  border-radius: 15px;
  background-color: #ffffff;
  padding: 30px 25px;
  max-width: 450px;
  width: 100%;
  box-shadow: 0 8px 20px rgba(0,0,0,0.25);
  text-align: center;
}

/* Centering the login box perfectly */
.center-container {
  height: 80vh;
  display: flex;
  justify-content: center; /* horizontal center */
  align-items: center;     /* vertical center */
}

/* Form title */
form.login-box h2 {
  color: crimson;
  font-weight: bold;
  margin-bottom: 20px;
}

/* Labels */
form.login-box label {
  font-weight: bold;
  color: #333333;
  text-align: left;
  display: block;
  margin-bottom: 5px;
}

/* Inputs and dropdown */
form.login-box input.form-control,
form.login-box select.form-control {
  border-radius: 6px;
  border: 1px solid #ccc;
  padding: 10px 12px;
  font-size: 14px;
  margin-bottom: 15px;
  height: 45px;
}

/* Dropdown options */
form.login-box select.form-control option {
  font-size: 14px;
}

/* Submit button */
form.login-box button.btn-success {
  background-color: #007bff;
  border-color: #007bff;
  font-weight: bold;
  width: 100%;
  padding: 12px 0;
  border-radius: 6px;
  font-size: 14px;
}

form.login-box button.btn-success:hover {
  background-color: #0056b3;
  box-shadow: 0 4px 12px rgba(0,0,0,0.3);
}

/* Error/message styling */
form.login-box p.animate__pulse {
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

	<!-- Center container for login box -->
	<div class="container center-container">
		<form action="./LoginSrv" method="post" class="login-box animate__animated animate__zoomIn">
			
			<div style="font-weight: bold;" class="text-center">
				<h2>Login Form</h2>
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
				<div class="col-md-12 form-group">
					<label for="last_name">Username</label> 
					<input type="email" placeholder="Enter Username" name="username" class="form-control" id="last_name" required>
				</div>
			</div>

			<div class="row">
				<div class="col-md-12 form-group">
					<label for="last_name">Password</label> 
					<input type="password" placeholder="Enter Password" name="password" class="form-control" id="last_name" required>
				</div>
			</div>

			<div class="row">
				<div class="col-md-12 form-group">
					<label for="userrole">Login As</label> 
					<select name="usertype" id="userrole" class="form-control" required>
						<option value="customer" selected>CUSTOMER</option>
						<option value="admin">ADMIN</option>
					</select>
				</div>
			</div>

			<div class="row">
				<div class="col-md-12 text-center">
					<button type="submit" class="btn btn-success">Login</button>
				</div>
			</div>

		</form>
	</div>

	<%@ include file="footer.html"%>

</body>
</html>
