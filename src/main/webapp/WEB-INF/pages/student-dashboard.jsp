<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

<style>

body{
    margin:0;
    padding:0;
    background:#eef3f8;
    font-family:Arial,Helvetica,sans-serif;
}

/* Hero Section */

.student-hero{
    height:320px;
    background:linear-gradient(135deg,#1cc88a,#36b9cc,#224abe);
    position:relative;
}

.hero-overlay{
    position:absolute;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background:rgba(0,0,0,0.60);
    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;
    color:#fff;
    text-align:center;
}

.hero-overlay h1{
    font-size:50px;
    font-weight:bold;
}

.hero-overlay p{
    font-size:22px;
}

/* Dashboard Cards */

.dashboard-card{
    background:#fff;
    border-radius:20px;
    padding:35px;
    text-align:center;
    box-shadow:0 10px 30px rgba(0,0,0,.15);
    transition:.4s;
}

.dashboard-card:hover{
    transform:translateY(-10px);
    box-shadow:0 18px 35px rgba(0,0,0,.25);
}

.card-icon{
    font-size:65px;
    margin-bottom:20px;
}

.dashboard-card h3{
    margin-bottom:15px;
}

.dashboard-card p{
    color:#666;
}

.dashboard-card .btn{
    width:100%;
    border-radius:30px;
    font-weight:bold;
}

footer{
    padding:18px;
    text-align:center;
    background:#fff;
    margin-top:40px;
}

</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

<div class="container">

<a class="navbar-brand" href="#">
<i class="fas fa-graduation-cap"></i>
SMS
</a>

<button class="navbar-toggler"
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
<a class="nav-link" href="profile">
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

Welcome,

${sessionScope.loginName}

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

<!-- Hero -->

<section class="student-hero">

<div class="hero-overlay">

<h1>
Welcome ${sessionScope.loginName}
</h1>

<p>

Manage Your Profile & Courses Easily

</p>

</div>

</section>

<!-- Dashboard -->

<div class="container py-5">

<div class="row g-4">

<div class="col-lg-4">

<div class="dashboard-card">

<i class="fas fa-user-circle card-icon text-primary"></i>

<h3>My Profile</h3>

<p>View your profile information.</p>

<a href="profile" class="btn btn-primary">

View Profile

</a>

</div>

</div>

<div class="col-lg-4">

<div class="dashboard-card">

<i class="fas fa-user-edit card-icon text-warning"></i>

<h3>Edit Profile</h3>

<p>Update your personal information.</p>

<a href="profile/edit" class="btn btn-warning">

Edit Profile

</a>

</div>

</div>

<div class="col-lg-4">

<div class="dashboard-card">

<i class="fas fa-book-open card-icon text-success"></i>

<h3>My Course</h3>

<p>View your enrolled course.</p>

<a href="course" class="btn btn-success">

View Course

</a>

</div>

</div>

</div>

</div>

<footer>

© 2026 Student Management System

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>