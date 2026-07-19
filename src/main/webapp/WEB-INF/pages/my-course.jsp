<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Course</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">



<div class="container my-5">
<div class="row justify-content-center">
<div class="col-lg-6">
<div class="card shadow">
<div class="card-header bg-success text-white"><h4>My Course</h4></div>
<div class="card-body">
    <p><strong>Course Name:</strong> ${student.course.courseName}</p>
    <p><strong>Duration:</strong> ${student.course.duration}</p>
    <p><strong>Fees:</strong> ${student.course.fees}</p>
    <p><strong>Description:</strong> ${student.course.description}</p>
</div>
</div>
</div>
</div>
</div>


</body>
</html>
