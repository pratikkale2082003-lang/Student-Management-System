<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Student</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<jsp:include page="navbar.jsp"/>

<div class="container my-5">
<div class="row justify-content-center">
<div class="col-lg-8">
<div class="card shadow">
<div class="card-header bg-primary text-white"><h4>Add Student</h4></div>
<div class="card-body">

<c:if test="${not empty error}">
    <div class="alert alert-danger">${error}</div>
</c:if>

<form action="${pageContext.request.contextPath}/add-student" method="post">
<div class="row">
    <div class="col-md-6 mb-3"><label class="form-label">Full Name</label><input type="text" name="name" class="form-control" required></div>
    <div class="col-md-6 mb-3"><label class="form-label">Username</label><input type="text" name="username" class="form-control" required></div>
</div>
<div class="row">
    <div class="col-md-6 mb-3"><label class="form-label">Email</label><input type="email" name="email" class="form-control" required></div>
    <div class="col-md-6 mb-3"><label class="form-label">Password</label><input type="password" name="password" class="form-control" required></div>
</div>
<div class="row">
    <div class="col-md-6 mb-3"><label class="form-label">Roll Number</label><input type="text" name="rollNo" class="form-control" required></div>
    <div class="col-md-6 mb-3"><label class="form-label">Phone</label><input type="text" name="phone" class="form-control" required></div>
</div>
<div class="row">
    <div class="col-md-6 mb-3"><label class="form-label">Department</label><input type="text" name="department" class="form-control" required></div>
    <div class="col-md-6 mb-3"><label class="form-label">Marks</label><input type="number" step="0.01" name="marks" class="form-control" required></div>
</div>
<div class="row">
    <div class="col-md-6 mb-3"><label class="form-label">Date of Birth</label><input type="date" name="dateOfBirth" class="form-control" required></div>
    <div class="col-md-6 mb-3">
        <label class="form-label">Course</label>
        <select name="courseId" class="form-control" required>
            <c:forEach items="${courses}" var="c">
                <option value="${c.courseId}">${c.courseName}</option>
            </c:forEach>
        </select>
    </div>
</div>
<button type="submit" class="btn btn-primary w-100">Add Student</button>
</form>

</div>
</div>
</div>
</div>
</div>


</body>
</html>
