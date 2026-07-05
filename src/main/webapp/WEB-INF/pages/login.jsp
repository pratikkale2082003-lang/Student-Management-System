<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Student Management System | Login</title>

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

body{

height:100vh;

display:flex;

justify-content:center;

align-items:center;

background:linear-gradient(-45deg,#4e73df,#1cc88a,#36b9cc,#224abe);

background-size:400% 400%;

animation:bgAnimation 12s ease infinite;

}

@keyframes bgAnimation{

0%{background-position:0% 50%;}

50%{background-position:100% 50%;}

100%{background-position:0% 50%;}

}

.login-card{

width:420px;

background:rgba(255,255,255,.15);

backdrop-filter:blur(20px);

border-radius:20px;

padding:35px;

box-shadow:0 10px 40px rgba(0,0,0,.25);

color:white;

}

.login-card h2{

text-align:center;

margin-bottom:25px;

font-weight:bold;

}

.form-control{

height:48px;

border-radius:12px;

padding-left:42px;

}

.input-group{

position:relative;

margin-bottom:18px;

}

.input-group i{

position:absolute;

left:15px;

top:16px;

color:#666;

z-index:10;

}

.password-toggle{

position:absolute;

right:15px;

top:16px;

cursor:pointer;

color:#666;

z-index:10;

}

.btn-login{

width:100%;

height:48px;

font-size:18px;

border-radius:12px;

font-weight:bold;

background:#0d6efd;

transition:.3s;

}

.btn-login:hover{

background:#084298;

transform:scale(1.02);

}

.alert{

border-radius:10px;

}

a{

text-decoration:none;

}

.links{

display:flex;

justify-content:space-between;

font-size:14px;

margin-top:10px;

}

.register{

text-align:center;

margin-top:20px;

font-size:15px;

}

.spinner-border{

display:none;

width:18px;

height:18px;

margin-right:8px;

}

.footer{

text-align:center;

margin-top:20px;

font-size:13px;

color:#eee;

}

</style>

</head>

<body>

<div class="login-card">

<h2>
<i class="fa-solid fa-user-lock"></i>
Login
</h2>

<!-- Error Message -->

<c:if test="${not empty sessionScope.error}">
<div class="alert alert-danger">
${sessionScope.error}
</div>
<c:remove var="error" scope="session"/>
</c:if>

<!-- Success Message -->

<c:if test="${not empty sessionScope.success}">
<div class="alert alert-success">
${sessionScope.success}
</div>
<c:remove var="success" scope="session"/>
</c:if>

<form action="/login2" method="post" onsubmit="loading()">

<div class="input-group">

<i class="fa-solid fa-user"></i>

<input
type="text"
class="form-control"
name="username"
placeholder="Enter Username"
required>

</div>

<div class="input-group">

<i class="fa-solid fa-lock"></i>

<input
type="password"
class="form-control"
id="password"
name="password"
placeholder="Enter Password"
required>

<span
class="password-toggle"
onclick="togglePassword()">

<i
id="eye"
class="fa-solid fa-eye"></i>

</span>

</div>

<div class="d-flex justify-content-between mb-3">

<div>

<input type="checkbox" name="remember">

Remember Me

</div>

<a href="/forgot-password" class="text-white">

Forgot Password?

</a>

</div>

<button
id="loginBtn"
class="btn btn-primary btn-login">

<span
class="spinner-border spinner-border-sm"
id="spinner">

</span>

Login

</button>

</form>

<div class="register">

Don't have an account?

<a href="register" class="text-warning fw-bold">

Register Now

</a>

</div>

<div class="footer">

© 2026 Student Management System

</div>

</div>

<script>

function togglePassword(){

let password=document.getElementById("password");

let eye=document.getElementById("eye");

if(password.type==="password"){

password.type="text";

eye.classList.remove("fa-eye");

eye.classList.add("fa-eye-slash");

}else{

password.type="password";

eye.classList.remove("fa-eye-slash");

eye.classList.add("fa-eye");

}

}

function loading(){

document.getElementById("spinner").style.display="inline-block";

document.getElementById("loginBtn").disabled=true;

}

</script>

</body>
</html>