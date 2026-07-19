<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

</head>

<body class="bg-light">

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

<div class="container">

<a class="navbar-brand" href="student-dashboard">
<i class="fas fa-graduation-cap"></i> SMS
</a>

<button class="navbar-toggler" type="button"
data-bs-toggle="collapse"
data-bs-target="#menu">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse" id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item">
<a class="nav-link" href="student-dashboard">
Dashboard
</a>
</li>

<li class="nav-item">
<a class="nav-link active" href="profile">
My Profile
</a>
</li>

<li class="nav-item">
<a class="nav-link" href="course">
My Course
</a>
</li>

<li class="nav-item">
<a class="nav-link text-warning">
<i class="fas fa-user-circle"></i>
Welcome, ${sessionScope.loginName}
</a>
</li>

<li class="nav-item">
<a class="nav-link text-danger" href="logout">
<i class="fas fa-sign-out-alt"></i>
Logout
</a>
</li>

</ul>

</div>

</div>

</nav>

<!-- Profile -->

<div class="container my-5">

<div class="row justify-content-center">

<div class="col-lg-7">

<div class="card shadow">

<div class="card-header bg-primary text-white">

<h4>My Profile</h4>

</div>

<div class="card-body">

<p><strong>Name :</strong> ${student.name}</p>

<p><strong>Roll No :</strong> ${student.rollNo}</p>

<p><strong>Email :</strong> ${user.email}</p>

<p><strong>Username :</strong> ${user.username}</p>

<p><strong>Phone :</strong> ${student.phone}</p>

<p><strong>Department :</strong> ${student.department}</p>

<p><strong>Marks :</strong> ${student.marks}</p>

<p><strong>Date of Birth :</strong> ${student.dateOfBirth}</p>

<p><strong>Course :</strong> ${student.course.courseName}</p>

<a href="${pageContext.request.contextPath}/profile/edit"
class="btn btn-warning">

Edit Profile

</a>

</div>

</div>

</div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>