<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial, Helvetica, sans-serif;
}

body{
background:#f5f7fb;
}

/* Navbar */

.navbar{
background:#0b1f4d;
}

.navbar-brand{
font-size:28px;
font-weight:bold;
color:#fff !important;
}

.nav-link{
color:white !important;
margin-right:20px;
font-size:18px;
}

.admin-name{
color:#ffc107;
font-weight:bold;
}

/* Hero */

.hero{
height:350px;
background:url("images/admin.jpg") center center/cover no-repeat;
position:relative;
}

.hero::before{
content:"";
position:absolute;
top:0;
left:0;
height:100%;
width:100%;
background:rgba(0,0,0,.65);
}

.hero-content{
position:relative;
z-index:2;
height:100%;
display:flex;
justify-content:center;
align-items:center;
flex-direction:column;
color:white;
}

.hero-content h1{
font-size:55px;
font-weight:bold;
}

.hero-content p{
font-size:22px;
}

/* Cards */

.dashboard{
padding:60px 0;
}

.card-box{
background:white;
border-radius:20px;
padding:35px;
text-align:center;
transition:.4s;
box-shadow:0 10px 25px rgba(0,0,0,.15);
}

.card-box:hover{
transform:translateY(-10px);
box-shadow:0 20px 40px rgba(0,0,0,.25);
}

.card-icon{
height:120px;
width:120px;
margin:auto;
border-radius:50%;
display:flex;
justify-content:center;
align-items:center;
font-size:50px;
margin-bottom:20px;
}

.blue{
background:#e8f0ff;
color:#2563eb;
}

.green{
background:#e8fff0;
color:#16a34a;
}

.yellow{
background:#fff9df;
color:#eab308;
}

.cyan{
background:#e8fbff;
color:#06b6d4;
}

.card-box h3{
margin-bottom:25px;
}

.btn-custom{
width:100%;
border-radius:30px;
font-size:18px;
}

footer{
padding:20px;
text-align:center;
background:white;
}

</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg">

<div class="container">

<a class="navbar-brand" href="#">
<i class="fa-solid fa-graduation-cap"></i> SMS
</a>

<button class="navbar-toggler bg-white" data-bs-toggle="collapse"
data-bs-target="#menu">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse" id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item">
<a class="nav-link" href="#">Dashboard</a>
</li>

<li class="nav-item">
<a class="nav-link" href="view-students">Students</a>
</li>

<li class="nav-item">
<a class="nav-link" href="view-courses">Courses</a>
</li>

<li class="nav-item">
    <a class="nav-link admin-name">
        <i class="fa-solid fa-user"></i>
        Welcome, ${sessionScope.loginName}
    </a>
</li>

<li class="nav-item">
<a class="nav-link" href="logout">
<i class="fa-solid fa-right-from-bracket"></i> Logout
</a>
</li>

</ul>

</div>

</div>

</nav>

<!-- Hero -->

<section class="hero">

<div class="hero-content">

<h1>Welcome Admin</h1>

<p>Student Management System Dashboard</p>

</div>

</section>

<!-- Cards -->

<section class="dashboard">

<div class="container">

<div class="row g-4">

<div class="col-lg-3">

<div class="card-box">

<div class="card-icon blue">
<i class="fa-solid fa-user-plus"></i>
</div>

<h3>Add Student</h3>

<a href="add-student" class="btn btn-primary btn-custom">
Open →
</a>

</div>

</div>

<div class="col-lg-3">

<div class="card-box">

<div class="card-icon green">
<i class="fa-solid fa-users"></i>
</div>

<h3>View Students</h3>

<a href="view-students" class="btn btn-success btn-custom">
Open →
</a>

</div>

</div>

<div class="col-lg-3">

<div class="card-box">

<div class="card-icon yellow">
<i class="fa-solid fa-book"></i>
</div>

<h3>Add Course</h3>

<a href="add-course" class="btn btn-warning text-white btn-custom">
Open →
</a>

</div>

</div>

<div class="col-lg-3">

<div class="card-box">

<div class="card-icon cyan">
<i class="fa-solid fa-graduation-cap"></i>
</div>

<h3>View Courses</h3>

 <a href="view-courses" class="btn btn-info text-white btn-custom">
Open →
</a>

</div>

</div>

</div>

</div>

</section>

<footer>

© 2026 Student Management System. All Rights Reserved.

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>