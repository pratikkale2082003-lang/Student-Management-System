<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Student Registration</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;
}

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
    padding:40px 15px;
}

.register-card{
    border:none;
    border-radius:20px;
    overflow:hidden;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(12px);
    box-shadow:0 15px 40px rgba(0,0,0,.35);
}

.card-header{
    background:linear-gradient(135deg,#007bff,#00c6ff);
    color:#fff;
    text-align:center;
    padding:25px;
}

.card-header h2{
    margin:0;
    font-weight:700;
}

.card-body{
    padding:35px;
    background:#ffffff;
}

.form-label{
    font-weight:600;
    color:#444;
}

.form-control{
    height:48px;
    border-radius:10px;
    border:1px solid #ced4da;
    transition:.3s;
}

.form-control:focus{
    border-color:#0d6efd;
    box-shadow:0 0 8px rgba(13,110,253,.3);
}

select.form-control{
    height:48px;
}

.btn-register{
    width:100%;
    height:50px;
    border:none;
    border-radius:10px;
    font-size:18px;
    font-weight:600;
    background:linear-gradient(135deg,#007bff,#00c6ff);
    color:white;
    transition:.3s;
}

.btn-register:hover{
    transform:translateY(-2px);
    box-shadow:0 8px 20px rgba(0,123,255,.35);
}

.alert{
    border-radius:10px;
}

.login-link{
    text-align:center;
    margin-top:20px;
    font-size:15px;
}

.login-link a{
    text-decoration:none;
    color:#0d6efd;
    font-weight:600;
}

.login-link a:hover{
    text-decoration:underline;
}

@media(max-width:768px){

    .card-body{
        padding:25px;
    }

    .btn-register{
        height:48px;
    }
}

</style>

</head>

<body>

<div class="container">

<div class="row justify-content-center">

<div class="col-lg-8">

<div class="card shadow register-card">

<div class="card-header">

<h2>Student Registration</h2>

</div>

<div class="card-body">

<c:if test="${not empty error}">
    <div class="alert alert-danger">
        ${error}
    </div>
</c:if>

<c:if test="${not empty success}">
    <div class="alert alert-success">
        ${success}
    </div>
</c:if>

<form action="register" method="post">

<div class="row">

<div class="col-md-6 mb-3">
<label class="form-label">Full Name</label>

<input type="text"
name="name"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">Username</label>

<input type="text"
name="username"
class="form-control"
required>

</div>

</div>

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">Email</label>

<input type="email"
name="email"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">Password</label>

<input type="password"
name="password"
class="form-control"
required>

</div>

</div>

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">Roll Number</label>

<input type="text"
name="rollNo"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">Phone Number</label>

<input type="text"
name="phone"
class="form-control"
required>

</div>

</div>

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">Department</label>

<input type="text"
name="department"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">Marks</label>

<input type="number"
step="0.01"
name="marks"
class="form-control"
required>

</div>

</div>

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">Date of Birth</label>

<input type="date"
name="dateOfBirth"
class="form-control"
required>

</div>

<div class="col-md-6 mb-3">

<label class="form-label">Select Course</label>

<select name="courseId" class="form-control" required>

<c:forEach items="${courses}" var="c">

<option value="${c.courseId}">
${c.courseName}
</option>

</c:forEach>

</select>

</div>

</div>
                        <button type="submit"
                                class="btn btn-primary btn-register">
                            Register
                        </button>

                    </form>

                    <div class="login-link mt-3">
                        Already have an account?
                        <a href="login">Login Here</a>
                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>