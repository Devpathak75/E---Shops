<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page
    import="com.dev.service.impl.*,com.dev.service.*,com.dev.beans.*,java.util.*,javax.servlet.ServletOutputStream,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Profile Details</title>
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

<!-- Inline CSS for professional info box and spacing -->
<style>
/* Professional Profile Info Box */
.card-info {
    background-color: #ffffff; /* white background */
    border-radius: 15px;       /* smooth rounded corners */
    box-shadow: 0 8px 20px rgba(0,0,0,0.15); /* deeper, softer shadow */
    padding: 30px 25px;        /* more padding for premium look */
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.card-info:hover {
    transform: translateY(-5px); /* subtle lift on hover */
    box-shadow: 0 12px 25px rgba(0,0,0,0.2); /* stronger shadow on hover */
}

.card-info .row p.mb-0 {
    font-weight: 500;          /* slightly bolder labels */
    color: #555555;            /* subtle dark gray for text */
}

.card-info .row p.text-muted {
    font-weight: 400;
    color: #777777;            /* secondary text gray */
}

.card-info hr {
    border-top: 1px solid #e0e0e0; /* lighter divider */
    margin: 15px 0;
}

/* Optional: add subtle color to headings */
.card-info h4 {
    color: #007bff;
    font-weight: 600;
    margin-bottom: 20px;
}

/* Add spacing from header */
.container.bg-secondary {
    margin-top: 30px; /* space from header */
}
</style>

</head>
<body style="background-color: #F0FFF0;">

<%
    /* Checking the user credentials */
    String userName = (String) session.getAttribute("username");
    String password = (String) session.getAttribute("password");

    if (userName == null || password == null) {
        response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    }

    UserService dao = new UserServiceImpl();
    UserBean user = dao.getUserDetails(userName, password);
    if (user == null)
        user = new UserBean("Test User", 98765498765L, "dev@gmail.com", "tanvi residency, panchavati, nashik", 12345, "abcde");
%>

<jsp:include page="header.jsp" />

<div class="container bg-secondary">
    <div class="row">
        <div class="col">
            <nav aria-label="breadcrumb" class="bg-light rounded-3 p-3 mb-4">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item"><a href="index.jsp">Home</a></li>
                </ol>
            </nav>
        </div>
    </div>

    <div class="row">
        <!-- Left Column: Profile Picture & Sidebar -->
        <div class="col-lg-4">
            <!-- Profile Picture Card -->
            <div class="card mb-4">
                <div class="card-body text-center">
                    <img src="images/profile.jpg" class="rounded-circle img-fluid"
                        style="width: 150px;">
                    <h5 class="my-3">
                        Hello <%=user.getName()%> here!!
                    </h5>
                </div>
            </div>

            <!-- Sidebar Card: My Profile -->
            <div class="card mb-4 mb-lg-0">
                <div class="card-body p-0">
                    <ul class="list-group list-group-flush rounded-3">
                        <li class="text-center list-group-item d-flex justify-content-between align-items-center p-3">
                            <h1>My Profile</h1>
                        </li>
                    </ul>
                </div>
            </div>
        </div>

        <!-- Right Column: Profile Details (Professional Box) -->
        <div class="col-lg-8">
            <div class="card mb-4 card-info">
                <div class="card-body">
                    <h4>Profile Information</h4>
                    <div class="row">
                        <div class="col-sm-3">
                            <p class="mb-0">Full Name</p>
                        </div>
                        <div class="col-sm-9">
                            <p class="text-muted mb-0"><%=user.getName()%></p>
                        </div>
                    </div>
                    <hr>
                    <div class="row">
                        <div class="col-sm-3">
                            <p class="mb-0">Email</p>
                        </div>
                        <div class="col-sm-9">
                            <p class="text-muted mb-0"><%=user.getEmail()%></p>
                        </div>
                    </div>
                    <hr>
                    <div class="row">
                        <div class="col-sm-3">
                            <p class="mb-0">Phone</p>
                        </div>
                        <div class="col-sm-9">
                            <p class="text-muted mb-0"><%=user.getMobile()%></p>
                        </div>
                    </div>
                    <hr>
                    <div class="row">
                        <div class="col-sm-3">
                            <p class="mb-0">Address</p>
                        </div>
                        <div class="col-sm-9">
                            <p class="text-muted mb-0"><%=user.getAddress()%></p>
                        </div>
                    </div>
                    <hr>
                    <div class="row">
                        <div class="col-sm-3">
                            <p class="mb-0">PinCode</p>
                        </div>
                        <div class="col-sm-9">
                            <p class="text-muted mb-0"><%=user.getPinCode()%></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<br><br><br>

<%@ include file="footer.html"%>

</body>
</html>
