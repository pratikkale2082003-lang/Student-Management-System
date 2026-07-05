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
}

body{
    background:linear-gradient(135deg,#4facfe,#00f2fe);
    font-family:Arial, Helvetica, sans-serif;
    padding:40px 0;
}

.register-card{
    border:none;
    border-radius:18px;
    overflow:hidden;
}

.card-header{
    background:#0d6efd;
    color:white;
    text-align:center;
    padding:20px;
}

.card-body{
    padding:30px;
}

.form-control{
    border-radius:10px;
    height:45px;
}

textarea.form-control{
    height:100px;
}

.form-label{
    font-weight:bold;
    margin-bottom:6px;
}

.btn-register{
    width:100%;
    height:48px;
    border-radius:10px;
    font-size:18px;
    font-weight:bold;
}

.btn-register:hover{
    background:#084298;
}

.login-link{
    text-align:center;
    margin-top:20px;
}

.login-link a{
    text-decoration:none;
    font-weight:bold;
}

.login-link a:hover{
    color:red;
}
</style>

</head>

<body>

<div class="container">

    <div class="row justify-content-center">

        <div class="col-lg-8">

            <div class="card shadow-lg register-card">

                <div class="card-header">
                    <h2>Student Registration</h2>
                </div>

                <div class="card-body">

                    <form action="register" method="post">

                        <div class="row">

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Full Name</label>
                                <input type="text" name="name"
                                    class="form-control"
                                    placeholder="Enter Full Name" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Username</label>
                                <input type="text" name="username"
                                    class="form-control"
                                    placeholder="Enter Username" required>
                            </div>

                        </div>

                        <div class="row">

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Email</label>
                                <input type="email" name="email"
                                    class="form-control"
                                    placeholder="Enter Email" required>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Password</label>
                                <input type="password" name="password"
                                    class="form-control"
                                    placeholder="Enter Password" required>
                            </div>

                        </div>

                        <div class="row">

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Mobile Number</label>
                                <input type="text" name="mobile"
                                    class="form-control"
                                    placeholder="Enter Mobile Number">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Date of Birth</label>
                                <input type="date" name="dateOfBirth"
                                    class="form-control">
                            </div>

                        </div>

                        <div class="mb-3">
                            <label class="form-label">Address</label>
                            <textarea name="address"
                                class="form-control"
                                placeholder="Enter Address"></textarea>
                        </div>

                        <div class="mb-4">
                            <label class="form-label">Select Course</label>

                            <select name="courseId" class="form-control">

                                <c:forEach items="${courses}" var="c">

                                    <option value="${c.courseId}">
                                        ${c.courseName}
                                    </option>

                                </c:forEach>

                            </select>
                        </div>

                        <button type="submit"
                            class="btn btn-primary btn-register">
                            Register
                        </button>

                    </form>

                    <div class="login-link">
                        Already have an account?
                        <a href="login">Login Here</a>
                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

</body>
</html>