<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Student Management System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body class="bg-light">

<!-- Include Navbar -->
<jsp:include page="navbar.jsp"/>

<div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-md-8">

            <div class="card shadow-lg">

                <div class="card-header bg-primary text-white text-center">

                    <h2>Student Management System</h2>

                </div>

                <div class="card-body text-center">

                    <h4>Welcome</h4>

                    <p>
                        Student Registration and Course Management System
                    </p>

                    <a href="/login" class="btn btn-success me-2">
                        Login
                    </a>

                    <a href="/register" class="btn btn-primary">
                        Register
                    </a>

                </div>

            </div>

        </div>

    </div>

</div>

</body>
</html>