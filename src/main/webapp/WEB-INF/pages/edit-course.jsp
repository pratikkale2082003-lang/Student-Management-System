<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Course</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<jsp:include page="navbar.jsp"/>

<div class="container my-5">
<div class="row justify-content-center">
<div class="col-lg-6">
<div class="card shadow">
<div class="card-header bg-warning"><h4>Edit Course</h4></div>
<div class="card-body">

<form action="${pageContext.request.contextPath}/edit-course/${course.courseId}" method="post">
    <div class="mb-3"><label class="form-label">Course Name</label><input type="text" name="courseName" class="form-control" value="${course.courseName}" required></div>
    <div class="mb-3"><label class="form-label">Duration</label><input type="text" name="duration" class="form-control" value="${course.duration}" required></div>
    <div class="mb-3"><label class="form-label">Fees</label><input type="number" step="0.01" name="fees" class="form-control" value="${course.fees}" required></div>
    <div class="mb-3"><label class="form-label">Description</label><textarea name="description" class="form-control" rows="3">${course.description}</textarea></div>
    <button type="submit" class="btn btn-warning w-100">Save Changes</button>
</form>

</div>
</div>
</div>
</div>
</div>

<jsp:include page="footer.jsp"/>
</body>
</html>
