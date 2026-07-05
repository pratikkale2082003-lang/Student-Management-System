<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Student Management System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

html{
scroll-behavior:smooth;
}

body{
background:#f5f7fb;
}

/*================ NAVBAR =================*/

.navbar{
background:rgba(10,20,40,.55)!important;
backdrop-filter:blur(12px);
padding:14px 0;
}

.navbar-brand{
font-size:24px;
font-weight:bold;
color:#fff!important;
display:flex;
align-items:center;
gap:10px;
}

.navbar-brand i{
color:#ffc107;
}

.nav-link{
color:#eee!important;
margin-left:20px;
font-weight:500;
position:relative;
}

.nav-link:hover{
color:#ffc107!important;
}

.nav-link.active{
color:#fff!important;
}

.nav-link.active::after{
content:"";
position:absolute;
left:0;
bottom:-6px;
width:100%;
height:2px;
background:#3b82f6;
}

.btn-login-outline{
border:1px solid #fff;
color:#fff;
border-radius:8px;
padding:8px 22px;
margin-left:20px;
font-weight:500;
transition:.25s;
}

.btn-login-outline:hover{
background:#fff;
color:#0d2b52;
}

.btn-register{
background:#2563eb;
color:#fff;
border-radius:8px;
padding:8px 22px;
margin-left:12px;
font-weight:500;
transition:.25s;
}

.btn-register:hover{
background:#1d4ed8;
color:#fff;
}

/*================ HERO =================*/

.hero{
min-height:100vh;
background:
linear-gradient(rgba(0,0,0,.7),rgba(0,0,0,.65)),
url("/resources/images/students.png");
background-size:cover;
background-position:center;
display:flex;
align-items:center;
position:relative;
padding-top:100px;
padding-bottom:60px;
}

.hero h1{
font-size:52px;
font-weight:800;
color:white;
line-height:1.15;
}

.hero .title-underline{
width:80px;
height:4px;
background:#3b82f6;
margin:18px 0 22px;
}

.hero p{
font-size:18px;
color:#dfe3ea;
margin-bottom:30px;
max-width:520px;
}

.hero-btn{
padding:12px 28px;
border-radius:8px;
font-size:16px;
margin-right:14px;
font-weight:600;
}

.btn-hero-primary{
background:#2563eb;
border:none;
color:#fff;
}

.btn-hero-primary:hover{
background:#1d4ed8;
color:#fff;
}

.btn-hero-outline{
background:transparent;
border:1px solid #fff;
color:#fff;
}

.btn-hero-outline:hover{
background:#fff;
color:#0d2b52;
}

.student-img{
width:100%;
border-radius:16px;
}

/*============== STATS BAR (inside hero) ================*/

.stats-bar{
margin-top:45px;
background:rgba(10,20,40,.5);
border:1px solid rgba(255,255,255,.25);
border-radius:14px;
padding:22px 30px;
display:inline-flex;
gap:35px;
backdrop-filter:blur(6px);
flex-wrap:wrap;
}

.stats-bar .stat-item{
display:flex;
align-items:center;
gap:12px;
color:#fff;
}

.stats-bar .stat-icon{
width:42px;
height:42px;
border-radius:50%;
display:flex;
align-items:center;
justify-content:center;
font-size:18px;
}

.stats-bar .icon-blue{background:rgba(59,130,246,.25); color:#60a5fa;}
.stats-bar .icon-purple{background:rgba(139,92,246,.25); color:#a78bfa;}
.stats-bar .icon-pink{background:rgba(236,72,153,.25); color:#f472b6;}

.stats-bar h3{
font-size:22px;
font-weight:700;
margin:0;
}

.stats-bar p{
font-size:14px;
margin:0;
color:#cbd5e1;
}

/*============== BENEFITS SECTION =================*/

.benefits{
padding:90px 0 60px;
}

.eyebrow{
text-align:center;
color:#2563eb;
font-weight:700;
letter-spacing:1px;
font-size:14px;
display:flex;
align-items:center;
justify-content:center;
gap:12px;
margin-bottom:10px;
}

.eyebrow::before,
.eyebrow::after{
content:"";
width:30px;
height:2px;
background:#2563eb;
}

.section-title{
font-size:38px;
font-weight:800;
text-align:center;
color:#111827;
margin-bottom:15px;
}

.divider{
display:flex;
align-items:center;
justify-content:center;
gap:10px;
margin-bottom:50px;
}

.divider::before,
.divider::after{
content:"";
width:120px;
height:1px;
background:#c7d2e0;
}

.divider i{
color:#6d5bd0;
font-size:14px;
}

.benefit-card{
background:#fff;
border-radius:12px;
padding:35px 25px;
text-align:center;
box-shadow:0 8px 24px rgba(0,0,0,.06);
height:100%;
border-bottom:4px solid transparent;
transition:.3s;
}

.benefit-card:hover{
transform:translateY(-6px);
box-shadow:0 14px 30px rgba(0,0,0,.1);
}

.benefit-card .icon-circle{
width:64px;
height:64px;
border-radius:50%;
display:flex;
align-items:center;
justify-content:center;
font-size:26px;
margin:0 auto 20px;
}

.benefit-card h5{
font-weight:700;
margin-bottom:12px;
color:#1f2937;
}

.benefit-card p{
color:#6b7280;
font-size:14.5px;
line-height:1.5;
margin:0;
}

.card-1{border-color:#3b82f6;}
.card-1 .icon-circle{background:#dbeafe; color:#2563eb;}

.card-2{border-color:#10b981;}
.card-2 .icon-circle{background:#d1fae5; color:#10b981;}

.card-3{border-color:#8b5cf6;}
.card-3 .icon-circle{background:#ede9fe; color:#8b5cf6;}

.card-4{border-color:#f59e0b;}
.card-4 .icon-circle{background:#fef3c7; color:#f59e0b;}

.card-5{border-color:#ec4899;}
.card-5 .icon-circle{background:#fce7f3; color:#ec4899;}

/*============== CTA BANNER =================*/

.cta-banner{
margin:20px auto 80px;
max-width:1200px;
background:linear-gradient(90deg,#2563eb,#7c3aed);
border-radius:16px;
padding:40px 50px;
display:flex;
align-items:center;
justify-content:space-between;
color:#fff;
box-shadow:0 15px 35px rgba(37,99,235,.25);
}

.cta-banner .cta-left{
display:flex;
align-items:center;
gap:25px;
}

.cta-icon{
width:64px;
height:64px;
background:#fff;
color:#2563eb;
border-radius:50%;
display:flex;
align-items:center;
justify-content:center;
font-size:26px;
flex-shrink:0;
}

.cta-banner h4{
font-weight:700;
margin-bottom:8px;
}

.cta-banner p{
margin:0;
color:#e5e7ff;
font-size:15px;
max-width:520px;
}

.cta-right i{
font-size:60px;
color:rgba(255,255,255,.35);
}

@media(max-width:991px){
.cta-banner{flex-direction:column; text-align:center; gap:20px;}
.cta-banner .cta-left{flex-direction:column;}
.stats-bar{flex-wrap:wrap; gap:20px;}
}

</style>

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg navbar-dark fixed-top">

<div class="container">

<a class="navbar-brand" href="#">
<i class="fa-solid fa-graduation-cap"></i>
Student Management System
</a>

<button class="navbar-toggler"
data-bs-toggle="collapse"
data-bs-target="#menu">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse" id="menu">

<ul class="navbar-nav ms-auto align-items-lg-center">

<li class="nav-item">
<a class="nav-link active" href="#">Home</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#about">About</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#features">Features</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#benefits">Benefits</a>
</li>

<li class="nav-item">
<a class="nav-link" href="#contact">Contact</a>
</li>

<li class="nav-item">
<a href="/login2" class="btn-login-outline">Login</a>
</li>

<li class="nav-item">
<a href="/register3" class="btn-register">Register</a>
</li>

</ul>

</div>

</div>

</nav>

<!-- HERO -->

<section class="hero">

<div class="container">

<div class="row align-items-center">

<div class="col-lg-7">

<h1>
Student<br>
Management System
</h1>

<div class="title-underline"></div>

<p>
A complete solution to manage students, courses, attendance,
exams, results and much more &ndash; all in one place.
</p>

<a href="/login" class="btn hero-btn btn-hero-primary">
<i class="fa-solid fa-right-to-bracket"></i>
Login
</a>

<a href="/register" class="btn hero-btn btn-hero-outline">
<i class="fa-solid fa-user-plus"></i>
Register Now
</a>

<div class="stats-bar">

<div class="stat-item">
<div class="stat-icon icon-blue">
<i class="fa-solid fa-users"></i>
</div>
<div>
<h3>1000+</h3>
<p>Students</p>
</div>
</div>

<div class="stat-item">
<div class="stat-icon icon-purple">
<i class="fa-solid fa-book-open"></i>
</div>
<div>
<h3>250+</h3>
<p>Courses</p>
</div>
</div>

<div class="stat-item">
<div class="stat-icon icon-pink">
<i class="fa-solid fa-award"></i>
</div>
<div>
<h3>50+</h3>
<p>Faculty</p>
</div>
</div>

</div>

</div>

</div>

</div>

</section>

<!-- BENEFITS -->

<section class="benefits" id="benefits">

<div class="container">

<div class="eyebrow">WHY CHOOSE US</div>

<h2 class="section-title">Benefits of Our System</h2>

<div class="divider"><i class="fa-solid fa-star"></i></div>

<div class="row g-4">

<div class="col-md-4 col-lg">
<div class="benefit-card card-1">
<div class="icon-circle">
<i class="fa-solid fa-users"></i>
</div>
<h5>Centralized Management</h5>
<p>Manage all student data, courses and records in one centralized system.</p>
</div>
</div>

<div class="col-md-4 col-lg">
<div class="benefit-card card-2">
<div class="icon-circle">
<i class="fa-regular fa-clock"></i>
</div>
<h5>Save Time</h5>
<p>Automate tasks and reduce manual work, saving valuable time.</p>
</div>
</div>

<div class="col-md-4 col-lg">
<div class="benefit-card card-3">
<div class="icon-circle">
<i class="fa-solid fa-chart-column"></i>
</div>
<h5>Better Performance</h5>
<p>Improve efficiency and make data-driven decisions easily.</p>
</div>
</div>

<div class="col-md-4 col-lg">
<div class="benefit-card card-4">
<div class="icon-circle">
<i class="fa-solid fa-shield-halved"></i>
</div>
<h5>Secure &amp; Reliable</h5>
<p>Ensure data security with role-based access and backups.</p>
</div>
</div>

<div class="col-md-4 col-lg">
<div class="benefit-card card-5">
<div class="icon-circle">
<i class="fa-solid fa-mobile-screen"></i>
</div>
<h5>Access Anywhere</h5>
<p>Access information anytime, anywhere from any device.</p>
</div>
</div>

</div>

</div>

</section>

<!-- CTA BANNER -->

<section class="container">

<div class="cta-banner">

<div class="cta-left">

<div class="cta-icon">
<i class="fa-solid fa-graduation-cap"></i>
</div>

<div>
<h4>Empowering Education with Technology</h4>
<p>Our Student Management System helps institutions focus more on teaching and less on paperwork.</p>
</div>

</div>

<div class="cta-right d-none d-md-block">
<i class="fa-solid fa-book-open-reader"></i>
</div>

</div>

</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
