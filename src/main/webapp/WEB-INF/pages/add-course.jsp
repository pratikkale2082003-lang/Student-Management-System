<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Course</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<jsp:include page="navbar.jsp"/>

<div class="container my-5">
<div class="row justify-content-center">
<div class="col-lg-6">
<div class="card shadow">
<div class="card-header bg-warning"><h4>Add Course</h4></div>
<div class="card-body">

<c:if test="${not empty error}">
    <div class="alert alert-danger">${error}</div>
</c:if>

<form action="${pageContext.request.contextPath}/add-course" method="post">
    <div class="mb-3"><label class="form-label">Course Name</label><input type="text" name="courseName" class="form-control" required></div>
    <div class="mb-3"><label class="form-label">Duration</label><input type="text" name="duration" class="form-control" placeholder="e.g. 4 Years" required></div>
    <div class="mb-3"><label class="form-label">Fees</label><input type="number" step="0.01" name="fees" class="form-control" required></div>
    <div class="mb-3"><label class="form-label">Description</label><textarea name="description" class="form-control" rows="3"></textarea></div>
    <button type="submit" class="btn btn-warning w-100">Add Course</button>
</form>

</div>
</div>
</div>
</div>
</div>


</body>
</html>
